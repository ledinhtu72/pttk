<%@ page import="dao.MatchDAO, model.Match, dao.TeamDAO, model.Team, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    String ma = request.getParameter("maTran");
    MatchDAO dao = new MatchDAO();
    Match m = dao.findById(Integer.parseInt(ma));

    TeamDAO tdao = new TeamDAO();
    List<Team> teams = tdao.getAll();

    String ngay = "";
    if (m.getNgayThiDau() != null) {
        java.text.SimpleDateFormat f = new java.text.SimpleDateFormat("yyyy-MM-dd");
        ngay = f.format(m.getNgayThiDau());
    }
%>

<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Sửa lịch</title>

    <!-- BOOTSTRAP 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f7f7f7;
        }
        .container-box {
            max-width: 600px;
            margin: 40px auto;
            padding: 25px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .form-label {
            font-weight: 600;
        }
    </style>

</head>
<body>

<div class="container-box">
    <h3 class="text-center mb-4">Sửa lịch thi đấu</h3>

    <form action="xlCapNhatLich.jsp" method="post">

        <input type="hidden" name="maTran" value="<%=m.getMaTran()%>">

        <div class="mb-3">
            <label class="form-label">Đội nhà</label>
            <select name="doiNha" class="form-select">
                <% for (Team t : teams) { %>
                    <option value="<%=t.getMaDoi()%>"
                        <%= t.getMaDoi().equals(m.getDoiNha()) ? "selected" : "" %>>
                        <%=t.getTenDoi()%>
                    </option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Đội khách</label>
            <select name="doiKhach" class="form-select">
                <% for (Team t : teams) { %>
                    <option value="<%=t.getMaDoi()%>"
                        <%= t.getMaDoi().equals(m.getDoiKhach()) ? "selected" : "" %>>
                        <%=t.getTenDoi()%>
                    </option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Ngày thi đấu</label>
            <input type="date" name="ngayThiDau" class="form-control" value="<%=ngay%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Sân thi đấu</label>
            <input type="text" name="sanThiDau" class="form-control" value="<%=m.getSanThiDau()%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Vòng đấu</label>
            <input type="text" name="vongDau" class="form-control" value="<%=m.getVongDau()%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Loại trận</label>
            <input type="text" name="loaiTran" class="form-control" value="<%=m.getLoaiTran()%>">
        </div>

        <button class="btn btn-primary w-100 py-2">Cập nhật lịch</button>
    </form>

    <div class="text-center mt-3">
        <a href="gdDanhSachLich.jsp" class="text-decoration-none">⬅ Trở về danh sách</a>
    </div>
</div>

</body>
</html>

package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDate;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    // Xử lý GET: chuyển hướng về trang đặt hàng hoặc hiển thị thông báo
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.println("<h3>Truy cập không hợp lệ! Vui lòng đặt hàng thông qua biểu mẫu.</h3>");
        // Hoặc redirect về trang form:
        // resp.sendRedirect("order-form.html");
    }

    // Xử lý POST: lưu đơn hàng vào CSDL
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html; charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        String tenKH = req.getParameter("tenKH");
        String sdt = req.getParameter("sdt");
        String diaChi = req.getParameter("diaChi");

        try {
            int maGao = Integer.parseInt(req.getParameter("maGao"));
            int soLuong = Integer.parseInt(req.getParameter("soLuong"));
            LocalDate ngayDat = LocalDate.now();
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver"); // <<< Thêm dòng này

            Connection con = DriverManager.getConnection(
                    "jdbc:sqlserver://localhost:1433;databaseName=QuanLyGao;encrypt=true;trustServerCertificate=true;",
                    "sa", "123456");
            {

                String sql = "INSERT INTO DonHang (TenKH, SDT, DiaChi, NgayDat, MaGao, SoLuong) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, tenKH);
                ps.setString(2, sdt);
                ps.setString(3, diaChi);
                ps.setDate(4, Date.valueOf(ngayDat));
                ps.setInt(5, maGao);
                ps.setInt(6, soLuong);
                ps.executeUpdate();

                out.write("<h2>✅ Đặt hàng thành công! Cảm ơn quý khách " + tenKH + ".</h2>");
            }
        } catch (Exception ex) {
            ex.printStackTrace(out); // In lỗi trực tiếp ra trình duyệt
            out.write("<h3 style='color:red;'>❌ Lỗi khi đặt hàng: " + ex.getMessage() + "</h3>");
        }
    }
}

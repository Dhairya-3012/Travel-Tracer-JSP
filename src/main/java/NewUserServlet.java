import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class NewUserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name").trim();
        String color = req.getParameter("color");

        try (Connection db = DatabaseUtil.getConnection()) {
            String sql = "INSERT INTO users (name, color) VALUES (?, ?) RETURNING id";
            try (PreparedStatement stmt = db.prepareStatement(sql)) {
                stmt.setString(1, name);
                stmt.setString(2, color);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    int newUserId = rs.getInt("id");
                    req.getSession().setAttribute("currentUserId", newUserId);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/");
    }
}
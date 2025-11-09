import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AddCountryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String input = req.getParameter("country").trim();
        HttpSession session = req.getSession();
        int currentUserId = (Integer) session.getAttribute("currentUserId");

        String countryCode = null;

        try (Connection db = DatabaseUtil.getConnection()) {
            // 1. Find country code
            String sqlSelect = "SELECT country_code FROM countries WHERE LOWER(country_name) ILIKE ?";
            try (PreparedStatement stmt = db.prepareStatement(sqlSelect)) {
                stmt.setString(1, "%" + input.toLowerCase() + "%");
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    countryCode = rs.getString("country_code");
                }
            }

            // 2. If found, insert it
            if (countryCode != null) {
                try {
                    String sqlInsert = "INSERT INTO visited_countries (country_code, user_id) VALUES (?, ?)";
                    try (PreparedStatement stmt = db.prepareStatement(sqlInsert)) {
                        stmt.setString(1, countryCode);
                        stmt.setInt(2, currentUserId);
                        stmt.executeUpdate();
                    }
                } catch (Exception e) {
                    // Catch duplicate entry error
                    session.setAttribute("error", "You may have already added that country!");
                }
            } else {
                session.setAttribute("error", "No matching country found for \"" + input + "\".");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Database error.");
        }

        // Redirect back to the home page
        resp.sendRedirect(req.getContextPath() + "/");
    }
}

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();

        // Default to user 1 if not set
        Integer currentUserId = (Integer) session.getAttribute("currentUserId");
        if (currentUserId == null) {
            currentUserId = 1;
            session.setAttribute("currentUserId", currentUserId);
        }

        List<User> users = new ArrayList<>();
        User currentUser = null;
        List<String> visitedCountries = new ArrayList<>();
        String error = (String) session.getAttribute("error");

        if (error != null) {
            session.removeAttribute("error"); // Clear error after reading it
        }

        try (Connection db = DatabaseUtil.getConnection()) {

            // 1. Get all users
            try (Statement stmt = db.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM users")) {
                while (rs.next()) {
                    User user = new User(rs.getInt("id"), rs.getString("name"), rs.getString("color"));
                    users.add(user);
                    if (user.getId() == currentUserId) {
                        currentUser = user;
                    }
                }
            }

            // 2. Get visited countries for current user
            try (Statement stmt = db.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT country_code FROM visited_countries WHERE user_id = " + currentUserId)) {
                while (rs.next()) {
                    visitedCountries.add(rs.getString("country_code"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            error = "Database connection error.";
        }

        // 3. Set data as "attributes" for the JSP to use
        req.setAttribute("users", users);
        req.setAttribute("currentUser", currentUser);
        req.setAttribute("countries", visitedCountries);
        req.setAttribute("total", visitedCountries.size());
        req.setAttribute("error", error);

        // 4. Forward the request (and all its data) to index.jsp
        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}
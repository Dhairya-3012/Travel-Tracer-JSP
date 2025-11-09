import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // Check if "Add Family Member" was clicked
        if ("new".equals(req.getParameter("add"))) {
            resp.sendRedirect("new.jsp");
            return;
        }

        // Check if a user tab was clicked
        if (req.getParameter("user") != null) {
            try {
                int userId = Integer.parseInt(req.getParameter("user"));
                req.getSession().setAttribute("currentUserId", userId);
            } catch (NumberFormatException e) {
                // Do nothing if ID is invalid
            }
        }

        // Redirect back to home
        resp.sendRedirect(req.getContextPath() + "/");
    }
}
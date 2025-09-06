package murach.business.email;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import murach.business.User;

public class EmailListServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    // Lấy data từ form
    String first = req.getParameter("firstName");
    String last  = req.getParameter("lastName");
    String email = req.getParameter("email");

    User user = new User();
    user.setFirstName(first);
    user.setLastName(last);
    user.setEmail(email);

    // request scope: ngày hiện tại
    req.setAttribute("currentDate", LocalDate.now());

    // session scope: danh sách users + user hiện tại
    HttpSession session = req.getSession();
    @SuppressWarnings("unchecked")
    ArrayList<User> users = (ArrayList<User>) session.getAttribute("users");
    if (users == null) {
      users = new ArrayList<>();
      session.setAttribute("users", users);
    }
    users.add(user);
    session.setAttribute("user", user);

    // forward đến thanks.jsp
    req.getRequestDispatcher("/thanks.jsp").forward(req, resp);
  }

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
    req.getRequestDispatcher("/index.jsp").forward(req, resp);
  }
}

    package com.edu.hcmuaf.fit.webbanvemaybay.controllers.auth;

    import com.edu.hcmuaf.fit.webbanvemaybay.dao.UserKeyDao;
    import com.edu.hcmuaf.fit.webbanvemaybay.models.User;
    import com.edu.hcmuaf.fit.webbanvemaybay.models.UserKey;
    import com.edu.hcmuaf.fit.webbanvemaybay.services.auth.UserService;

    import jakarta.servlet.ServletException;
    import jakarta.servlet.annotation.WebServlet;
    import jakarta.servlet.http.HttpServlet;
    import jakarta.servlet.http.HttpServletRequest;
    import jakarta.servlet.http.HttpServletResponse;
    import jakarta.servlet.http.HttpSession;

    import java.io.IOException;

    @WebServlet(name = "LoginController", value = "/LoginController")
    public class LoginController extends HttpServlet {

        @Override
        protected void doGet(HttpServletRequest request,
                             HttpServletResponse response)
                throws ServletException, IOException {

            response.sendRedirect(
                    request.getContextPath()
                            + "/page/dang_nhap/dang_nhap.jsp"
            );
        }

        @Override
        protected void doPost(HttpServletRequest request,
                              HttpServletResponse response)
                throws ServletException, IOException {

            String username = request.getParameter("username");
            String password = request.getParameter("password");

            UserService userService = new UserService();
            User user = userService.login(username, password);

            if (user != null) {

                HttpSession session = request.getSession();

                // Lưu user đăng nhập
                session.setAttribute("user", user);

                // Lấy khóa đang hoạt động
                UserKeyDao userKeyDao = new UserKeyDao();
                UserKey userKey = userKeyDao.getActiveKeyByUserId(user.getId());

                // Lưu vào session
                session.setAttribute("userKey", userKey);

                // Thông báo
                session.setAttribute(
                        "messageLogin",
                        "Đăng nhập thành công"
                );

                // Chuyển về trang chủ
                response.sendRedirect(
                        request.getContextPath() + "/index.jsp"
                );

            } else {

                request.setAttribute(
                        "message",
                        "Tên đăng nhập hoặc mật khẩu không chính xác"
                );

                request.getRequestDispatcher(
                        "/page/dang_nhap/dang_nhap.jsp"
                ).forward(request, response);
            }
        }
    }
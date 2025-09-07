package iuh.fit.se.lad3.nguyenvanthach21082071_tuan3;


import iuh.fit.se.lad3.nguyenvanthach21082071_tuan3.entity.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import jakarta.servlet.RequestDispatcher;


public class RegistrationForm extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding(StandardCharsets.UTF_8.name());
        response.setCharacterEncoding(StandardCharsets.UTF_8.name());

        String fname  = trim(request.getParameter("txtFName"));
        String lname  = trim(request.getParameter("txtLName"));
        String dayStr   = request.getParameter("day");
        String monthStr = request.getParameter("month");
        String yearStr  = request.getParameter("year");
        String email  = trim(request.getParameter("txtEmail"));
        String mobile = trim(request.getParameter("txtMobileNumber"));
        String gender = trim(request.getParameter("gender"));
        String address= trim(request.getParameter("txtAddress"));
        String city   = trim(request.getParameter("txtCity"));
        String pin    = trim(request.getParameter("txtPinCode"));
        String state  = trim(request.getParameter("txtState"));
        String country= trim(request.getParameter("txtCountry"));
        String course = trim(request.getParameter("txtCourse"));
        String[] hobbiesArr = request.getParameterValues("chkHobbies");
        List<String> hobbies = (hobbiesArr == null) ? List.of() : Arrays.asList(hobbiesArr);

        LocalDate birthdate = null;
        try {
            int d = Integer.parseInt(Objects.toString(dayStr, "0"));
            int m = Integer.parseInt(Objects.toString(monthStr, "0"));
            int y = Integer.parseInt(Objects.toString(yearStr, "0"));
            if (d > 0 && m > 0 && y > 0) birthdate = LocalDate.of(y, m, d);
        } catch (Exception ignored) {}

        Student sv = new Student();
        sv.setFirstName(fname); sv.setLastName(lname); sv.setEmail(email);
        sv.setMobileNumber(mobile); sv.setGender(gender);
        sv.setAddress(address); sv.setCity(city); sv.setPinCode(pin);
        sv.setState(state); sv.setCountry(country);
        sv.setHobbies(hobbies); sv.setCourse(course); sv.setBirthdate(birthdate);

        request.setAttribute("student", sv);
        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/result-form.jsp");
        rd.forward(request, response);
    }

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp); // cho phép submit GET nếu giữ method GET ở form
    }

    private static String trim(String s) { return s == null ? null : s.trim(); }
}

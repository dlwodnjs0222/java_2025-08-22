package ctrl.du;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import ajaxDAO.DAOajax;

@WebServlet("/ajax3")
public class Ctrlajax2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Ctrlajax2() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html; charset=UTF-8");
		String str = new DAOajax().getMemberJSON();
		PrintWriter out = response.getWriter();
		out.println(str);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}

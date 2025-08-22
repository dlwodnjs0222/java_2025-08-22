package ctrl.du;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ajax")
public class Ctrlajax extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Ctrlajax() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html; charset=UTF-8");
		String str = "[{\"id\":100, \"title\": \"안녕하세요\"},\r\n"
				+ "{\"id\":200, \"title\": \"감사합니다\"},\r\n"
				+ "{\"id\":300, \"title\": \"고맙습니다\"}]";
		PrintWriter out = response.getWriter();
		out.println(str);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}

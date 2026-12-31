<%@ page import="java.util.concurrent.ThreadLocalRandom" %>
<%
if (session.getAttribute("secret") == null) {
    session.setAttribute("secret", ThreadLocalRandom.current().nextInt(101));
    session.setAttribute("attempts", 0);
}
String value = request.getParameter("guess");
if (value != null && value.matches("[0-9]{1,3}") && Integer.parseInt(value) <= 100) {
    int n = Integer.parseInt(value);
    int answer = (Integer) session.getAttribute("secret");
    int attempts = (Integer) session.getAttribute("attempts") + 1;
    session.setAttribute("attempts", attempts);
    if (n == answer) {
        out.print("Correct! Guesses taken: " + attempts);
        session.removeAttribute("secret");
    } else out.print(n < answer ? "Too low!" : "Too high!");
}
%>
<form method="post">
  <label>Guess 0 to 100 <input type="number" name="guess" min="0" max="100" required></label>
  <button>Guess</button>
</form>

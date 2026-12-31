<%@ Language=VBScript %>
<%
If IsEmpty(Session("target")) Then
    Randomize
    Session("target") = Int(Rnd * 101)
    Session("tries") = 0
End If
Set digits = New RegExp
digits.Pattern = "^[0-9]{1,3}$"
If digits.Test(Request.Form("guess")) Then
    n = CInt(Request.Form("guess"))
    If n <= 100 Then
        Session("tries") = Session("tries") + 1
        If n = Session("target") Then
            Response.Write "Correct! Guesses taken: " & Session("tries")
            Session.Contents.Remove "target"
        ElseIf n < Session("target") Then
            Response.Write "Too low!"
        Else
            Response.Write "Too high!"
        End If
    End If
End If
%>
<form method="post">
  <label>Guess 0 to 100 <input name="guess" type="number" min="0" max="100" required></label>
  <button>Guess</button>
</form>

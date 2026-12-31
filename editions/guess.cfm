<cfparam name="session.target" default="#randRange(0,100)#">
<cfparam name="session.tries" default="0">
<cfparam name="form.guess" default="">
<cfif isValid("integer", form.guess) AND val(form.guess) GTE 0 AND val(form.guess) LTE 100>
    <cfset session.tries++>
    <cfif form.guess EQ session.target>
        <cfoutput>Correct! Guesses taken: #session.tries#</cfoutput>
        <cfset session.target = randRange(0,100)>
        <cfset session.tries = 0>
    <cfelseif form.guess LT session.target>
        Too low!
    <cfelse>
        Too high!
    </cfif>
</cfif>
<form method="post">
  <label>Guess 0 to 100 <input name="guess" type="number" min="0" max="100" required></label>
  <button>Guess</button>
</form>

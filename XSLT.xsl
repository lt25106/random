<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <xsl:output method="text"/>
  <xsl:param name="seed" select="string(current-dateTime())"/>
  <xsl:param name="guesses" select="''"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="answer" select="floor(random-number-generator($seed)?number * 101)"/>
    <xsl:iterate select="tokenize(normalize-space($guesses), '\s+')[. castable as xs:integer]
                         [xs:integer(.) = (0 to 100)]">
      <xsl:on-completion>Guess a number between 0 and 100. Keep the same seed and append your next guess.&#10;</xsl:on-completion>
      <xsl:choose>
        <xsl:when test="xs:integer(.) = $answer">
          <xsl:value-of select="'Correct! Guesses taken: ' || position() || '&#10;'"/>
          <xsl:break/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="if (xs:integer(.) lt $answer) then 'Too low!&#10;' else 'Too high!&#10;'"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:iterate>
  </xsl:template>
</xsl:stylesheet>

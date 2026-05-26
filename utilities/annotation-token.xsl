<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" exclude-result-prefixes="nlp" version="1.0">

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>


<xsl:template match="nlp:annotation">
  <token end="{@end}" begin="{@begin}" start="{../nlp:token[@begin = current()/@begin]/@start}" finish="{../nlp:token[@end = current()/@end]/@finish}">
    <surface><xsl:value-of select="@surface"/></surface>
    <!-- 
    <lemma type="{@type}" penn="{../nlp:token[@end = current()/@end]/nlp:lemma/@penn}"><xsl:value-of select="@lemma"/></lemma>
     -->
    <lemma type="{@type}" penn="NN"><xsl:value-of select="@lemma"/></lemma>
   </token>
</xsl:template>


<xsl:template match="nlp:token[preceding-sibling::nlp:annotation[./@begin &lt;= current()/@begin and ./@end &gt;= current()/@end and ./lemma/@type = current()/lemma/@type][1]]"/>


</xsl:stylesheet>

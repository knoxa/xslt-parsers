<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" exclude-result-prefixes="nlp" version="1.0">

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>

<!-- 
<xsl:template match="nlp:lemma[. = 'of']">
  <xsl:copy>
  	<xsl:copy-of select="@penn"/>
    <xsl:attribute name="type"><xsl:value-of select="'OF'"/></xsl:attribute>
    <xsl:copy-of select="text()"/>
  </xsl:copy>
</xsl:template>
 -->	
<xsl:template match="nlp:lemma[. = 'of']">
  <xsl:copy-of select="."/>
  <lemma penn="{@penn}" type='OF'><xsl:copy-of select="text()"/></lemma>
</xsl:template>

</xsl:stylesheet>

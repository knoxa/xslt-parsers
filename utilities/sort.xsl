<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://example.org/nlp/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" version="1.0">

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>

<xsl:template match="nlp:sentence|nlp:token|nlp:annotation">
  <xsl:copy>
	<xsl:copy-of select="@*"/>
	<xsl:copy-of select="nlp:surface|nlp:lemma"/>
 	<xsl:apply-templates select="nlp:token|nlp:annotation">
 		<xsl:sort select="@begin" data-type="number" order="ascending"/>
 		<xsl:sort select="@end"   data-type="number" order="descending"/>
 		<xsl:sort select="count(nlp:token)" data-type="number" order="descending"/>
 		<xsl:sort select="nlp:lemma[1]/@type" data-type="text" order="descending"/>
 	</xsl:apply-templates>
  </xsl:copy>
</xsl:template>


</xsl:stylesheet>

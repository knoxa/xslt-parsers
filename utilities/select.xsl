<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" version="1.0">

<xsl:include href="dedupe.xsl"/>

<xsl:output method="xml" encoding="UTF-8" indent="yes"/>

<xsl:template match="/|*|@*|comment()|processing-instruction()|text()">
  <xsl:copy>
    <xsl:apply-templates select="*|@*|comment()|processing-instruction()|text()"/>
  </xsl:copy>
</xsl:template>

	
<xsl:template match="nlp:sentence">
  <xsl:copy>
  	<xsl:copy-of select="@*|comment()"/>
    <xsl:apply-templates select="nlp:token" mode="dedupe"/>
  </xsl:copy>
</xsl:template>

</xsl:stylesheet>

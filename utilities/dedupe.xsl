<?xml version="1.0"?>
<xsl:stylesheet xmlns="dedupe.xsl" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:nlp="http://uk.gov.dstl/baleen/parse" version="1.0">


<xsl:template match="nlp:token" mode="dedupe">
  <xsl:if test="not(preceding-sibling::nlp:token[./@begin &lt;= current()/@begin and ./@end &gt;= current()/@end])">
  	  <!-- this token is not "inside" another token -->
	  <xsl:if test="not(following-sibling::nlp:token[./@begin = current()/@begin and ./@end &gt; current()/@end])">
	  	<!-- not the start of a longer token -->
	    <xsl:apply-templates select="." mode="checkPreferences"/>
	  </xsl:if>
  </xsl:if>
</xsl:template>


<xsl:template match="nlp:token" mode="checkPreferences">
	<xsl:apply-templates select="."/>
</xsl:template>

<!-- 
<xsl:template match="token" mode="checkPreferences">
    <xsl:apply-templates select="."/>
</xsl:template>
 -->


</xsl:stylesheet>

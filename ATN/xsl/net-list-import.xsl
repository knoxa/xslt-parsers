<?xml version="1.0"?>
<xsl:stylesheet xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">


<xsl:template match="nlp:token[nlp:surface = ',' or nlp:surface = ';']" mode="commaN">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="itemN">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token[nlp:surface = ',' or nlp:surface = ';']" mode="comma1">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="itemN">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'and']" mode="and">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="itemN">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token" mode="item1">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="comma1">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token" mode="itemN">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="commaN">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token" mode="and"/>
<xsl:template match="nlp:token" mode="commaN"/>
<xsl:template match="nlp:token" mode="comma1"/>


</xsl:stylesheet>

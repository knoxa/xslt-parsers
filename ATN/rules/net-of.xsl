<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://knoxa.github.io/xml/flag" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:flag="http://knoxa.github.io/xml/flag" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:import href="../xsl/net-import.xsl"/>

<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>

<!--
	... for use after npvp
-->
 
<xsl:template match="nlp:token" mode="parse">

	<xsl:call-template name="networkParseResults">
		<xsl:with-param name="parseRTF">
		<xsl:apply-templates select="." mode="x"/>
		</xsl:with-param>
	</xsl:call-template>

</xsl:template>


<xsl:template match="nlp:token[nlp:lemma[@type = 'NP' or @type = 'Noun']]" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma = 'of']" mode="of">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="y">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[@type = 'Pronoun']]" mode="y">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="y">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[@type = 'NP' or @type = 'Noun']]" mode="y">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<flag:finish pos="{@end}">
		<flag:lemma type="{$lemma/@type}" pos="NP"><xsl:value-of select="$lemma"/></flag:lemma>
	</flag:finish>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
	<xsl:apply-templates select="." mode="item1">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token" mode="x"/>
<xsl:template match="nlp:token" mode="y"/>
<xsl:template match="nlp:token" mode="of"/>

</xsl:stylesheet>

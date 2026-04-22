<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://knoxa.github.io/xml/flag" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:flag="http://knoxa.github.io/xml/flag" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:import href="../xsl/net-import.xsl"/>

<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>

<!--
	...depends on npvp
-->
 
<xsl:template match="nlp:token" mode="parse">

	<xsl:call-template name="networkParseResults">
		<xsl:with-param name="parseRTF">
		<xsl:apply-templates select="." mode="x"/>
		</xsl:with-param>
	</xsl:call-template>

</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'of']" mode="of">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="y">
		<xsl:with-param name="lemma" select="$lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token[.//nlp:lemma[@type = '*role' or @type = '*relative' or @type = '*place' or @type = 'PLACE_TYPE' or @type = '*amount' or @type = '*x']]" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[1] = 'department']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[1] = 'branch']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma[1] = 'coast' or nlp:lemma[1] = 'head' or nlp:lemma[1] = 'mouth' or nlp:lemma[1] = 'bay' or nlp:lemma[1] = 'port']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[1] = 'number']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[1] = 'straits' or nlp:lemma[1] = 'sea' or nlp:lemma[1] = 'hook' or nlp:lemma[1] = 'firth' or nlp:lemma[1] = 'gulf']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma[1] = 'suburb' or nlp:lemma[1] = 'part' or nlp:lemma[1] = 'act']" mode="x">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of">
		<xsl:with-param name="lemma" select="nlp:lemma"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma = 'and']" mode="of">
	<xsl:param name="lemma"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="x">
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


<xsl:template match="nlp:token[nlp:lemma[@type = '*name' or @type = 'Noun' or @type = 'NP']]" mode="itemN">
	<xsl:param name="lemma" select="./nlp:lemma[1]"/>
	<xsl:if test="preceding-sibling::nlp:token[1]/nlp:lemma = 'and'">
	<flag:finish pos="{@end}">
		<flag:lemma pos="NP"><xsl:value-of select="$lemma"/></flag:lemma>
	</flag:finish>
	</xsl:if>
	<xsl:apply-imports/>
</xsl:template>

<xsl:template match="nlp:token" mode="itemN"/>


<xsl:template match="nlp:token" mode="x"/>
<xsl:template match="nlp:token" mode="y"/>
<xsl:template match="nlp:token" mode="of"/>

</xsl:stylesheet>

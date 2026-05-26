<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://knoxa.github.io/xml/flag" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:flag="http://knoxa.github.io/xml/flag" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" exclude-result-prefixes="nlp flag" version="1.0">

<xsl:import href="../xsl/net-import.xsl"/>
<xsl:import href="../xsl/net-list-import.xsl"/>

<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>


<xsl:template match="nlp:token[nlp:lemma/@type = 'NP' or nlp:lemma/@type = 'Noun' or nlp:lemma/@type = 'Adjective' or nlp:lemma/@penn = 'NN']" mode="parse">

	<xsl:call-template name="networkParseResults">
		<xsl:with-param name="parseRTF">
			<xsl:apply-templates select="." mode="item1"/>
		</xsl:with-param>
	</xsl:call-template>

</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Noun' or nlp:lemma/@penn = 'NN']" mode="item1">
	<xsl:apply-imports/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@type = 'NP']" mode="item1">
	<xsl:apply-imports/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@type = 'Noun' or nlp:lemma/@penn = 'NN']" mode="itemN">
	<xsl:if test="preceding-sibling::nlp:token[1]/nlp:lemma = 'and'">
	<flag:finish pos="{@end}">
		<flag:lemma type="Noun"/>
	</flag:finish>
	</xsl:if>
	<xsl:apply-imports/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@type = 'NP']" mode="itemN">
	<xsl:if test="preceding-sibling::nlp:token[1]/nlp:lemma = 'and'">
	<flag:finish pos="{@end}">
		<flag:lemma type="NP"/>
	</flag:finish>
	</xsl:if>
	<xsl:apply-imports/>
</xsl:template>

<xsl:template match="nlp:token" mode="item1"/>
<xsl:template match="nlp:token" mode="itemN"/>


</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?><xsl:stylesheet version="1.0" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../../xsl/parser.xsl"/>
<xsl:template match="nlp:token" mode="parse">
<xsl:copy>
<xsl:apply-templates select="@*|comment()"/>
<xsl:apply-templates select="*"/>
</xsl:copy>
<xsl:variable name="next-Noun" select="following-sibling::nlp:token[nlp:lemma/@type='Noun']"/>
<xsl:variable name="next-Adjective" select="following-sibling::nlp:token[nlp:lemma/@type='Adjective']"/>
<xsl:variable name="next-NP" select="following-sibling::nlp:token[nlp:lemma/@type='NP']"/>
<xsl:variable name="next-Role" select="following-sibling::nlp:token[nlp:lemma/@type='Role']"/>
<xsl:variable name="next-Name" select="following-sibling::nlp:token[nlp:lemma/@type='Name']"/>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-Noun/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'Noun'"/>
<xsl:with-param name="nextList" select="$next-Noun"/>
<xsl:with-param name="rule" select="'DNP -&gt; Determiner Noun'"/>
<xsl:with-param name="ruleId" select="'det-1'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-Adjective/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'Adjective'"/>
<xsl:with-param name="nextList" select="$next-Adjective"/>
<xsl:with-param name="rule" select="'DNP -&gt; Determiner Adjective'"/>
<xsl:with-param name="ruleId" select="'det-1'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-NP/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'NP'"/>
<xsl:with-param name="nextList" select="$next-NP"/>
<xsl:with-param name="rule" select="'DNP -&gt; Determiner NP'"/>
<xsl:with-param name="ruleId" select="'det-2'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-Role/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'Role'"/>
<xsl:with-param name="nextList" select="$next-Role"/>
<xsl:with-param name="rule" select="'DNP -&gt; Determiner Role'"/>
<xsl:with-param name="ruleId" select="'det-2'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-Name/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'Name'"/>
<xsl:with-param name="nextList" select="$next-Name"/>
<xsl:with-param name="rule" select="'DNP -&gt; Determiner Name'"/>
<xsl:with-param name="ruleId" select="'det-3'"/>
</xsl:call-template>
</xsl:if>
<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="parse"/>
</xsl:template>
</xsl:stylesheet>

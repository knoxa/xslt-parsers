<?xml version="1.0" encoding="UTF-8"?><xsl:stylesheet version="1.0" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../../xsl/parser.xsl"/>
<xsl:template match="nlp:token" mode="parse">
<xsl:copy>
<xsl:apply-templates select="@*|comment()"/>
<xsl:apply-templates select="*"/>
</xsl:copy>
<xsl:variable name="next-OF" select="following-sibling::nlp:token[nlp:lemma/@type='OF']"/>
<xsl:variable name="next-NP" select="following-sibling::nlp:token[nlp:lemma/@type='NP']"/>
<xsl:variable name="next-Noun" select="following-sibling::nlp:token[nlp:lemma/@type='Noun']"/>
<xsl:variable name="next-CD" select="following-sibling::nlp:token[nlp:lemma/@type='CD']"/>
<xsl:variable name="next-DNP" select="following-sibling::nlp:token[nlp:lemma/@type='DNP']"/>
<xsl:variable name="next-PNP" select="following-sibling::nlp:token[nlp:lemma/@type='PNP']"/>
<xsl:variable name="next-Name" select="following-sibling::nlp:token[nlp:lemma/@type='Name']"/>
<xsl:if test="nlp:lemma/@type='NP' and $next-OF[@start = current()/@finish+1] and $next-NP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'NP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'NP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-NP"/>
<xsl:with-param name="rule" select="'NP -&gt; NP OF NP'"/>
<xsl:with-param name="ruleId" select="'of-1'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-2'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Adjective' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Adjective'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; Adjective OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-2a'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-2'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; CD OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-3'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-CD[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'CD'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-CD"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF CD'"/>
<xsl:with-param name="ruleId" select="'of-3'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-CD[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'CD'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-CD"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF CD'"/>
<xsl:with-param name="ruleId" select="'of-3'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-NP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'NP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-NP"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF NP'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-PNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'PNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-PNP"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF PNP'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-OF[@start = current()/@finish+1] and $next-Name[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Name'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Name"/>
<xsl:with-param name="rule" select="'NP -&gt; Noun OF Name'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Pronoun' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Pronoun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'NP -&gt; Pronoun OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Determiner' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Determiner'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'NP -&gt; Determiner OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-4x'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Pronoun' and $next-OF[@start = current()/@finish+1] and $next-NP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Pronoun'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'NP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-NP"/>
<xsl:with-param name="rule" select="'NP -&gt; Pronoun OF NP'"/>
<xsl:with-param name="ruleId" select="'of-4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='NP' and $next-OF[@start = current()/@finish+1] and $next-Name[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'NP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Name'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Name"/>
<xsl:with-param name="rule" select="'NP -&gt; NP OF Name'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='NP' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'NP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; NP OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='NP' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'NP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'NP -&gt; NP OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='PP' and $next-OF[@start = current()/@finish+1] and $next-NP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'PP'"/>
<xsl:with-param name="right1Type" select="'PP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'NP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-NP"/>
<xsl:with-param name="rule" select="'PP -&gt; PP OF NP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-PNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'PNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-PNP"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF PNP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-Name[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Name'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Name"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF Name'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF Noun'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='DNP' and $next-OF[@start = current()/@finish+1] and $next-NP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'DNP'"/>
<xsl:with-param name="right1Type" select="'DNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'NP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-NP"/>
<xsl:with-param name="rule" select="'DNP -&gt; DNP OF NP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Role' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'Name'"/>
<xsl:with-param name="right1Type" select="'Role'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'Name -&gt; Role OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Role' and $next-OF[@start = current()/@finish+1] and $next-Name[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'Name'"/>
<xsl:with-param name="right1Type" select="'Role'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'Name'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-Name"/>
<xsl:with-param name="rule" select="'Name -&gt; Role OF Name'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='PNP' and $next-OF[@start = current()/@finish+1] and $next-DNP[@start - 1 = $next-OF[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'PNP'"/>
<xsl:with-param name="right1Type" select="'PNP'"/>
<xsl:with-param name="right2Type" select="'OF'"/>
<xsl:with-param name="right3Type" select="'DNP'"/>
<xsl:with-param name="nextList1" select="$next-OF"/>
<xsl:with-param name="nextList2" select="$next-DNP"/>
<xsl:with-param name="rule" select="'PNP -&gt; PNP OF DNP'"/>
<xsl:with-param name="ruleId" select="'of-5'"/>
</xsl:call-template>
</xsl:if>
<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="parse"/>
</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?><xsl:stylesheet version="1.0" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../../xsl/parser.xsl"/>
<xsl:template match="nlp:token" mode="parse">
<xsl:copy>
<xsl:apply-templates select="@*|comment()"/>
<xsl:apply-templates select="*"/>
</xsl:copy>
<xsl:variable name="next-Noun" select="following-sibling::nlp:token[nlp:lemma/@type='Noun']"/>
<xsl:variable name="next-Verb" select="following-sibling::nlp:token[nlp:lemma/@type='Verb']"/>
<xsl:variable name="next-Adverb" select="following-sibling::nlp:token[nlp:lemma/@type='Adverb']"/>
<xsl:variable name="next-Name" select="following-sibling::nlp:token[nlp:lemma/@type='Name']"/>
<xsl:variable name="next-Adjective" select="following-sibling::nlp:token[nlp:lemma/@type='Adjective']"/>
<xsl:variable name="next-CD" select="following-sibling::nlp:token[nlp:lemma/@type='CD']"/>
<xsl:variable name="next-MEASURE" select="following-sibling::nlp:token[nlp:lemma/@type='MEASURE']"/>
<xsl:variable name="next-PERCENT" select="following-sibling::nlp:token[nlp:lemma/@type='PERCENT']"/>
<xsl:variable name="next-SYM" select="following-sibling::nlp:token[nlp:lemma/@type='SYM']"/>
<xsl:variable name="next-TIME" select="following-sibling::nlp:token[nlp:lemma/@type='TIME']"/>
<xsl:variable name="next-Conjunction" select="following-sibling::nlp:token[nlp:lemma/@type='Conjunction']"/>
<xsl:variable name="next-Quantifier" select="following-sibling::nlp:token[nlp:lemma/@type='Quantifier']"/>
<xsl:variable name="next-Role" select="following-sibling::nlp:token[nlp:lemma/@type='Role']"/>
<xsl:variable name="next-Adposition" select="following-sibling::nlp:token[nlp:lemma/@type='Adposition']"/>
<xsl:variable name="next-Pronoun" select="following-sibling::nlp:token[nlp:lemma/@type='Pronoun']"/>
<xsl:if test="nlp:lemma/@type='Adjective' and $next-Noun/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'NP'"/>
<xsl:with-param name="right1Type" select="'Adjective'"/>
<xsl:with-param name="right2Type" select="'Noun'"/>
<xsl:with-param name="nextList" select="$next-Noun"/>
<xsl:with-param name="rule" select="'NP -&gt; Adjective Noun'"/>
<xsl:with-param name="ruleId" select="'11'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='TO' and $next-Verb/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'VP'"/>
<xsl:with-param name="right1Type" select="'TO'"/>
<xsl:with-param name="right2Type" select="'Verb'"/>
<xsl:with-param name="nextList" select="$next-Verb"/>
<xsl:with-param name="rule" select="'VP -&gt; TO Verb'"/>
<xsl:with-param name="ruleId" select="'11'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Noun' and $next-Noun/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Noun'"/>
<xsl:with-param name="right1Type" select="'Noun'"/>
<xsl:with-param name="right2Type" select="'Noun'"/>
<xsl:with-param name="nextList" select="$next-Noun"/>
<xsl:with-param name="rule" select="'Noun -&gt; Noun Noun'"/>
<xsl:with-param name="ruleId" select="'13'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Name' and $next-Noun/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Noun'"/>
<xsl:with-param name="right1Type" select="'Name'"/>
<xsl:with-param name="right2Type" select="'Noun'"/>
<xsl:with-param name="nextList" select="$next-Noun"/>
<xsl:with-param name="rule" select="'Noun -&gt; Name Noun'"/>
<xsl:with-param name="ruleId" select="'3'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Adjective' and $next-Adjective/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Adjective'"/>
<xsl:with-param name="right1Type" select="'Adjective'"/>
<xsl:with-param name="right2Type" select="'Adjective'"/>
<xsl:with-param name="nextList" select="$next-Adjective"/>
<xsl:with-param name="rule" select="'Adjective -&gt; Adjective Adjective'"/>
<xsl:with-param name="ruleId" select="'12'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Adverb' and $next-Adverb/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Adverb'"/>
<xsl:with-param name="right1Type" select="'Adverb'"/>
<xsl:with-param name="right2Type" select="'Adverb'"/>
<xsl:with-param name="nextList" select="$next-Adverb"/>
<xsl:with-param name="rule" select="'Adverb -&gt; Adverb Adverb'"/>
<xsl:with-param name="ruleId" select="'12'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-CD/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'CD'"/>
<xsl:with-param name="nextList" select="$next-CD"/>
<xsl:with-param name="rule" select="'CD -&gt; CD CD'"/>
<xsl:with-param name="ruleId" select="'14'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-MEASURE/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'MEASURE'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'MEASURE'"/>
<xsl:with-param name="nextList" select="$next-MEASURE"/>
<xsl:with-param name="rule" select="'MEASURE -&gt; CD MEASURE'"/>
<xsl:with-param name="ruleId" select="'m1'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Quantifier' and $next-CD/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'Quantifier'"/>
<xsl:with-param name="right2Type" select="'CD'"/>
<xsl:with-param name="nextList" select="$next-CD"/>
<xsl:with-param name="rule" select="'CD -&gt; Quantifier CD'"/>
<xsl:with-param name="ruleId" select="'14'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='MONEY' and $next-CD/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'MONEY'"/>
<xsl:with-param name="right2Type" select="'CD'"/>
<xsl:with-param name="nextList" select="$next-CD"/>
<xsl:with-param name="rule" select="'CD -&gt; MONEY CD'"/>
<xsl:with-param name="ruleId" select="'15'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-PERCENT/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'PERCENT'"/>
<xsl:with-param name="nextList" select="$next-PERCENT"/>
<xsl:with-param name="rule" select="'CD -&gt; CD PERCENT'"/>
<xsl:with-param name="ruleId" select="'16'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='MEASURE' and $next-Noun/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Noun'"/>
<xsl:with-param name="right1Type" select="'MEASURE'"/>
<xsl:with-param name="right2Type" select="'Noun'"/>
<xsl:with-param name="nextList" select="$next-Noun"/>
<xsl:with-param name="rule" select="'Noun -&gt; MEASURE Noun'"/>
<xsl:with-param name="ruleId" select="'5'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Quantifier' and $next-Adjective/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Adjective'"/>
<xsl:with-param name="right1Type" select="'Quantifier'"/>
<xsl:with-param name="right2Type" select="'Adjective'"/>
<xsl:with-param name="nextList" select="$next-Adjective"/>
<xsl:with-param name="rule" select="'Adjective -&gt; Quantifier Adjective'"/>
<xsl:with-param name="ruleId" select="'18'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-TIME/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'TIME'"/>
<xsl:with-param name="nextList" select="$next-TIME"/>
<xsl:with-param name="rule" select="'CD -&gt; CD TIME'"/>
<xsl:with-param name="ruleId" select="'19'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Role' and $next-Role/@start = current()/@finish + 1">
<xsl:call-template name="createToken2R">
<xsl:with-param name="leftType" select="'Role'"/>
<xsl:with-param name="right1Type" select="'Role'"/>
<xsl:with-param name="right2Type" select="'Role'"/>
<xsl:with-param name="nextList" select="$next-Role"/>
<xsl:with-param name="rule" select="'Role -&gt; Role Role'"/>
<xsl:with-param name="ruleId" select="'20'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='TO' and $next-Adverb[@start = current()/@finish+1] and $next-Verb[@start - 1 = $next-Adverb[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'VP'"/>
<xsl:with-param name="right1Type" select="'TO'"/>
<xsl:with-param name="right2Type" select="'Adverb'"/>
<xsl:with-param name="right3Type" select="'Verb'"/>
<xsl:with-param name="nextList1" select="$next-Adverb"/>
<xsl:with-param name="nextList2" select="$next-Verb"/>
<xsl:with-param name="rule" select="'VP -&gt; TO Adverb Verb'"/>
<xsl:with-param name="ruleId" select="'12'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Quantifier' and $next-Name[@start = current()/@finish+1] and $next-Noun[@start - 1 = $next-Name[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'Noun'"/>
<xsl:with-param name="right1Type" select="'Quantifier'"/>
<xsl:with-param name="right2Type" select="'Name'"/>
<xsl:with-param name="right3Type" select="'Noun'"/>
<xsl:with-param name="nextList1" select="$next-Name"/>
<xsl:with-param name="nextList2" select="$next-Noun"/>
<xsl:with-param name="rule" select="'Noun -&gt; Quantifier Name Noun'"/>
<xsl:with-param name="ruleId" select="'3'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-SYM[@start = current()/@finish+1] and $next-CD[@start - 1 = $next-SYM[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'SYM'"/>
<xsl:with-param name="right3Type" select="'CD'"/>
<xsl:with-param name="nextList1" select="$next-SYM"/>
<xsl:with-param name="nextList2" select="$next-CD"/>
<xsl:with-param name="rule" select="'CD -&gt; CD SYM CD'"/>
<xsl:with-param name="ruleId" select="'17'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-Conjunction[@start = current()/@finish+1] and $next-Quantifier[@start - 1 = $next-Conjunction[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'Conjunction'"/>
<xsl:with-param name="right3Type" select="'Quantifier'"/>
<xsl:with-param name="nextList1" select="$next-Conjunction"/>
<xsl:with-param name="nextList2" select="$next-Quantifier"/>
<xsl:with-param name="rule" select="'CD -&gt; CD Conjunction Quantifier'"/>
<xsl:with-param name="ruleId" select="'41'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='CD' and $next-Conjunction[@start = current()/@finish+1] and $next-CD[@start - 1 = $next-Conjunction[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'CD'"/>
<xsl:with-param name="right1Type" select="'CD'"/>
<xsl:with-param name="right2Type" select="'Conjunction'"/>
<xsl:with-param name="right3Type" select="'CD'"/>
<xsl:with-param name="nextList1" select="$next-Conjunction"/>
<xsl:with-param name="nextList2" select="$next-CD"/>
<xsl:with-param name="rule" select="'CD -&gt; CD Conjunction CD'"/>
<xsl:with-param name="ruleId" select="'42'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Adjective' and $next-Conjunction[@start = current()/@finish+1] and $next-Adjective[@start - 1 = $next-Conjunction[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'Adjective'"/>
<xsl:with-param name="right1Type" select="'Adjective'"/>
<xsl:with-param name="right2Type" select="'Conjunction'"/>
<xsl:with-param name="right3Type" select="'Adjective'"/>
<xsl:with-param name="nextList1" select="$next-Conjunction"/>
<xsl:with-param name="nextList2" select="$next-Adjective"/>
<xsl:with-param name="rule" select="'Adjective -&gt; Adjective Conjunction Adjective'"/>
<xsl:with-param name="ruleId" select="'4'"/>
</xsl:call-template>
</xsl:if>
<xsl:if test="nlp:lemma/@type='Pronoun' and $next-Adposition[@start = current()/@finish+1] and $next-Pronoun[@start - 1 = $next-Adposition[@start = current()/@finish+1]/@finish]">
<xsl:call-template name="createToken3R">
<xsl:with-param name="leftType" select="'Pronoun'"/>
<xsl:with-param name="right1Type" select="'Pronoun'"/>
<xsl:with-param name="right2Type" select="'Adposition'"/>
<xsl:with-param name="right3Type" select="'Pronoun'"/>
<xsl:with-param name="nextList1" select="$next-Adposition"/>
<xsl:with-param name="nextList2" select="$next-Pronoun"/>
<xsl:with-param name="rule" select="'Pronoun -&gt; Pronoun Adposition Pronoun'"/>
<xsl:with-param name="ruleId" select="'2'"/>
</xsl:call-template>
</xsl:if>
<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="parse"/>
</xsl:template>
</xsl:stylesheet>

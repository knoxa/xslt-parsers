<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://knoxa.github.io/xml/flag" xmlns:nlp="http://uk.gov.dstl/baleen/parse" xmlns:flag="http://knoxa.github.io/xml/flag" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:import href="../xsl/net-import.xsl"/>

<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>

<!-- 

START:  Det, Adj, Noun, Adverb, Verb
STOP:	Noun (NP), Verb (VP)

Det		-> Adj, Noun
Adj		-> Adj, and-adj, Noun
and		-> Adj
Noun	-> Noun

Adverb	-> Adverb, Verb, Adjective
Verb	-> Adverb, Verb, and-verb

 -->
 
<xsl:template match="nlp:token" mode="parse">

	<xsl:call-template name="networkParseResults">
		<xsl:with-param name="parseRTF">
		<xsl:apply-templates select="." mode="Det"/>
		<xsl:apply-templates select="." mode="Pronoun"/>
		<xsl:apply-templates select="." mode="Adverb"/>
		<xsl:apply-templates select="." mode="Verb"/>
		<xsl:apply-templates select="." mode="Adj"/>
		<xsl:apply-templates select="." mode="Noun"/>
		</xsl:with-param>
	</xsl:call-template>

</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Determiner']" mode="Det">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'all']" mode="Det">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Pronoun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'of']" mode="of">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Det"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Pronoun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@penn = 'VBN']" mode="Adj">
	<xsl:if test="preceding-sibling::nlp:token[1]/nlp:lemma/@type = 'Determiner' or preceding-sibling::nlp:token[1]/nlp:lemma/@penn = 'CD'">
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	</xsl:if>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Pronoun']" mode="Pronoun">
	<xsl:if test="not(preceding-sibling::nlp:token[1]/nlp:lemma/@penn = 'IN')">
		<!-- 
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Det"/>
		 -->
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	</xsl:if>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Adjective' or nlp:lemma/@type = 'Quantifier' or nlp:lemma/@penn = 'JJ']" mode="Adj">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and-adj"/>
	<xsl:if test="not(nlp:lemma/@penn = 'CD')">
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="comma-adj"/>
	</xsl:if>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="colon"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	<xsl:if test="preceding-sibling::nlp:token[1][nlp:lemma = 'the' or nlp:lemma = 'and']">
		<flag:finish pos="{@end}">
			<flag:lemma penn="{nlp:lemma[1]/@penn}" type="NP"><xsl:value-of select="nlp:lemma[1]"/></flag:lemma>
		</flag:finish>
	</xsl:if>
	<xsl:if test="nlp:lemma/@penn = 'CD' or nlp:lemma = 'one'">
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="of"/>
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="dash"/>
	</xsl:if>
</xsl:template>


<xsl:template match="nlp:token[nlp:surface = '-' or nlp:lemma = 'to']" mode="dash">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'del']" mode="Noun">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'more'][following-sibling::nlp:token[1]/nlp:lemma = 'than']" mode="Adj">
	<xsl:apply-templates select="following-sibling::nlp:token[2]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[2]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'approximately']" mode="Adj">
	<xsl:apply-templates select="following-sibling::nlp:token[2]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[2]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'and' or nlp:lemma = 'or']" mode="and-adj">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'and']" mode="and-verb">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Verb"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = ',']" mode="comma-adj">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and-adj"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Noun' or nlp:lemma/@type = 'NP' or nlp:lemma/@penn = 'CD' or nlp:lemma/@penn = 'NN' or nlp:lemma/@penn = 'NNS']" mode="Noun">
	<xsl:variable name="apostrophe" select='"&apos;"'/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	<xsl:if test="contains(nlp:lemma, $apostrophe) or contains(nlp:lemma, '’')">
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	</xsl:if>
	<!-- 
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and-noun"/>
	 -->
	 <xsl:if test="nlp:lemma/@penn = 'CD'">
	 </xsl:if>
	<flag:finish pos="{@end}">
		<flag:lemma penn="{nlp:lemma[1]/@penn}" type="NP"><xsl:copy-of select="nlp:lemma[1]/@type"/><xsl:value-of select="nlp:lemma[1]"/></flag:lemma>
	</flag:finish>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@penn = 'SYM'][starts-with(nlp:surface, '$')]" mode="Noun">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@penn = 'SYM'][./@begin = preceding-sibling::nlp:token[1]/@end]" mode="Noun">
	<xsl:variable name="apostrophe" select='"&apos;"'/>
	<xsl:if test="contains(nlp:lemma, $apostrophe) or contains(nlp:lemma, '’') or contains(nlp:lemma, '/')">
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
		<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
	</xsl:if>
	
</xsl:template>

<xsl:template match="nlp:token[nlp:surface = '-']" mode="Noun">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma = 'de']" mode="Noun">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma/@type = 'Adjective'][following-sibling::nlp:token[1][nlp:lemma/@penn = 'SYM'][string-length(translate(nlp:lemma[1], '.,;:', '')) = 0]]" mode="Noun">
	<flag:finish pos="{@end}">
		<flag:lemma penn="{nlp:lemma[1]/@penn}" type="NP"><xsl:value-of select="nlp:lemma[1]"/></flag:lemma>
	</flag:finish>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma/@type = 'Verb']" mode="Verb">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adverb"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Verb"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="and-verb"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="that"/>
	<flag:finish pos="{@end}">
		<flag:lemma penn="{nlp:lemma[1]/@penn}" type="VP"><xsl:value-of select="nlp:lemma[1]"/></flag:lemma>
	</flag:finish>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'that']" mode="that">
	<flag:finish pos="{@end}">
		<flag:lemma penn="{preceding-sibling::nlp:token[1]/nlp:lemma[1]/@penn}" type="VP"><xsl:value-of select="preceding-sibling::nlp:token[1]/nlp:lemma[1]"/></flag:lemma>
	</flag:finish>
</xsl:template>

<!-- 
<xsl:template match="nlp:token[nlp:lemma = 'to']" mode="Verb">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adverb"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Verb"/>
</xsl:template>
 -->


<xsl:template match="nlp:token[nlp:lemma/@type = 'Adverb' or nlp:lemma/@penn = 'TO']" mode="Adverb">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Verb"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adverb"/>
	<xsl:if test="preceding-sibling::nlp:token[1][nlp:lemma/@type = 'Verb' or nlp:lemma/@type = 'Adverb']">
	<flag:finish pos="{@end}">
		<flag:lemma penn="{preceding-sibling::nlp:token[nlp:lemma/@type = 'Verb'][1]/nlp:lemma[1]/@penn}" type="VP"><xsl:value-of select="preceding-sibling::nlp:token[nlp:lemma/@type = 'Verb'][1]/nlp:lemma[1]"/></flag:lemma>
	</flag:finish>
	</xsl:if>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'able']" mode="Adverb">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Verb"/>
</xsl:template>

<xsl:template match="nlp:token[nlp:lemma = ':']" mode="colon">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 's']" mode="Adj">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
</xsl:template>
<xsl:template match="nlp:token[nlp:lemma = 's']" mode="Noun">
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Adj"/>
	<xsl:apply-templates select="following-sibling::nlp:token[1]" mode="Noun"/>
</xsl:template>


<xsl:template match="nlp:token[nlp:lemma = 'which']" mode="Pronoun"/>
<xsl:template match="nlp:token[nlp:lemma = 'will']" mode="Noun"/>
<xsl:template match="nlp:token[nlp:lemma = 'be'][not(nlp:lemma = &quot;'s&quot;)]" mode="Noun"/>
<xsl:template match="nlp:token[nlp:lemma/@type = 'Verb' and preceding-sibling::nlp:token[1][nlp:lemma = 'will']]" mode="Noun"/>
<xsl:template match="nlp:token[nlp:lemma/@type = 'Noun' and preceding-sibling::nlp:token[1][nlp:lemma = 'and']]" mode="Verb"/>


<xsl:template match="nlp:token[nlp:lemma = 'other']" mode="Adverb"/>

<xsl:template match="nlp:token[nlp:lemma = 'today' and following-sibling::nlp:token[1][nlp:lemma/@type = 'Verb']]" mode="Noun"/>
<xsl:template match="nlp:token[nlp:lemma/@type = 'Adverb' and following-sibling::nlp:token[1][nlp:lemma/@type = 'Verb']]" mode="Noun"/>

<xsl:template match="nlp:token[following-sibling::nlp:token[1]/nlp:lemma/@penn = 'CD']" mode="comma-adj"/>

<xsl:template match="nlp:token[following-sibling::nlp:token[1]/nlp:lemma/@type = '*amount']" mode="Noun"/>
<xsl:template match="nlp:token[nlp:lemma = 'that']" mode="Det"/>

<xsl:template match="nlp:token[nlp:lemma ='yesterday' or nlp:lemma ='today' or nlp:lemma ='tonight' or nlp:lemma ='tomorrow']" mode="Noun"/>

<xsl:template match="nlp:token" mode="Noun"/>
<xsl:template match="nlp:token" mode="and-adj"/>
<xsl:template match="nlp:token" mode="comma-adj"/>
<xsl:template match="nlp:token" mode="and-verb"/>
<xsl:template match="nlp:token" mode="Adj"/>
<xsl:template match="nlp:token" mode="Det"/>
<xsl:template match="nlp:token" mode="of"/>
<xsl:template match="nlp:token" mode="dash"/>
<xsl:template match="nlp:token" mode="Adverb"/>
<xsl:template match="nlp:token" mode="Verb"/>
<xsl:template match="nlp:token" mode="that"/>
<xsl:template match="nlp:token" mode="Pronoun"/>
<xsl:template match="nlp:token" mode="colon"/>


</xsl:stylesheet>

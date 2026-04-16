# CFG

A Context Free Grammar ([CFG](https://en.wikipedia.org/wiki/Context-free_grammar)) parser.

The [make-rules.xsl](xsl/make-rules.xsl) stylesheet transforms production rules to a stylesheet that can apply the rules to Baleen XML.
The rules stylesheets import [parser.xsl](xsl/parser.xsl) to handle the generation of composite tokens in the output.

Production rules can be applied iteratively. 


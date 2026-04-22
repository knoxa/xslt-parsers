# ATN

An Augmented Transition Network ([ATN](https://en.wikipedia.org/wiki/Augmented_transition_network)) parser.

A stylesheet of ATN rules build compound tokens from chains of smaller tokens. Various different chains may be produced from the same input.
The rules stylesheet imports [net-import.xsl](xsl/net-import.xsl) to manage the process and select the best parse results.

This parser depends on the [node-set()](https://www.xml.com/pub/a/2003/07/16/nodeset.html) extension.

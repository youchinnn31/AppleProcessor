{{
  import { IdentifierNode, LiteralNode } from "../ast/expression.js";
}}

Identifire = ident:$([a-zA-Z][a-zA-Z0-9]*) {
  return IdentifierNode(ident);
}

Number = num:$[0-9]+ {
  return LiteralNode(Number(num));
}

_ = [ \t\n\r]*;

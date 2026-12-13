import type {Literal,Identifier} from "estree";

export function LiteralNode(value: number): Literal{
  return {
    type: "Literal",
    value
  };
}

export function IdentifierNode(name: string): Identifier{
  return {
    type: "Identifier",
    name
  }
}

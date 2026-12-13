import type {Literal,Identifier,BinaryExpression,BinaryOperator,Expression,AssignmentExpression,AssignmentOperator,Pattern} from "estree";

export function literalNode(value: number): Literal{
  return {
    type: "Literal",
    value
  };
};

export function identifierNode(name: string): Identifier{
  return {
    type: "Identifier",
    name
  };
};

export function binaryExpressionNode(operator: BinaryOperator,left: Expression,right: Expression): BinaryExpression{
  return {
    type: "BinaryExpression",
    operator,
    left,
    right
  };
};

export function assignmentExpressionNode(operator: AssignmentOperator,left: Pattern|Expression,right: Expression): AssignmentExpression{
  return {
    type: "AssignmentExpression",
    operator,
    left,
    right
  }
}

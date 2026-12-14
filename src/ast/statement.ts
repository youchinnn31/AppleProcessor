import type {ExpressionStatement,Expression,BlockStatement,Statement,Directive,Literal,IfStatement,WhileStatement} from "estree";

export function directiveNode(expression: Literal,directive: string): Directive{
  return {
    type: "ExpressionStatement",
    expression,
    directive
  };
};

export function expressionStatementNode(expression: Expression): ExpressionStatement{
  return {
    type: "ExpressionStatement",
    expression
  };
};

export function blockStatementNode(body: Statement[]):BlockStatement{
  return {
    type: "BlockStatement",
    body
  };
};

export function ifStatementNode(test: Expression,consequent: Statement,alternate: Statement|null): IfStatement{
  return {
    type: "IfStatement",
    test,
    consequent,
    alternate
  };
};

export function whileStatementNode(test: Expression,body: Statement): WhileStatement{
  return {
    type: "WhileStatement",
    test,
    body
  };
} ;

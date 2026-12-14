import type {VariableDeclaration,VariableDeclarator,Pattern,Expression} from "estree";

export function variableDeclarationNode(declarations: VariableDeclarator[]): VariableDeclaration{
  return {
    type: "VariableDeclaration",
    declarations,
    kind: "var"
  };
};

export function variableDeclaratorNode(id: Pattern,init: Expression): VariableDeclarator{
  return {
    type: "VariableDeclarator",
    id,
    init
  };
};

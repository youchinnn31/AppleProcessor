import {ValiableDeclaration,ValiableDeclarator,Pattern,Expression} from "estree";

export function valiableDeclarationNode(declarations: ValiableDeclarator[]): ValiableDeclaration{
  return {
    type: "ValiableDeclaration",
    declarations,
    kind: "var"
  };
};

export function valiableDeclaratorNode(id: Pattern,init: Expression): ValiableDeclarator{
  return {
    type: "ValiableDeclarator",
    id,
    init
  };
};

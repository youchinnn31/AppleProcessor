{{
  import { identifierNode, literalNode,binaryExpressionNode,variableDeclaratorNode,variableDeclarationNode,assignmentExpressionNode } from "../ast/expression.js";
}}

additiveOP="🍎🍏🍏🍎" {return "+";} / "🍎🍏🍏🍏" {return "-";};
multipleOP="🍏🍎🍎🍎" {return "*";} / "🍏🍎🍎🍏" {return "/";} / "🍏🍎🍏🍎" {return "%";};
conditionOP="🍏🍎🍏🍏" {return "==";} / "🍏🍏🍎🍎" {return "<=";} / "🍏🍏🍎🍏" {return "<";} / "🍏🍏🍏🍎" {return ">";} / "🍏🍏🍏🍏" {return ">=";};
assignmentOP="🍎🍏🍎🍏" {return "=";};

assignmentExpression = _ left:additiveExpression _ op:assignmentOP _ right:additiveExpression{
    return assignmentExpressionNode(op,left,right);
  };

variableDeclaration = _ "🍎🍎🍎🍎" _ declarator:variableDeclarator _ {
    return variableDeclarationNode(declarator);
  };

variableDeclarator= _ id:identifier _ init:("🍎🍏🍎🍏" _ value:additiveExpression _ {
          return value;
      })? {
          return variableDeclaratorNode(id, init);
      };

conditionExpression = _ left:additiveExpression _ op:conditionOP _ right:additiveExpression _ {
    return {
        binaryExpressionNode(op,left,right);
      };
  };

additiveExpression = _ left:multipleExpression _ tail:(op:additiveOP _ right:multipleExpression _ {
      return {op, right};
    })* {
      return tail.reduce((left, {op, right}) => {
        return binaryExpressionNode(op, left, right);
      }, left);
    };

multipleExpression= _ left:primary _tail:(op:multipleOP _ right:primary _ {
      return {op, right};
    })* {
      return tail.reduce((left, {op, right}) => {
        return binaryExpressionNode(op, left, right);
      }, left);
    };

primary=_"(" _ expr:additiveExpression _ ")" _ {
    return expr;
  } /identifire / number;

identifire = ident:$([a-zA-Z][a-zA-Z0-9]*) {
  return identifierNode(ident);
};

number = num:$[0-9]+ {
  return literalNode(Number(num));
};

_ = [ \t\n\r]*;

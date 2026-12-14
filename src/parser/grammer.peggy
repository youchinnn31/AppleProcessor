{{
  import {programNode} from "../ast/program.js";
  import { identifierNode, literalNode,binaryExpressionNode,assignmentExpressionNode } from "../ast/expression.js";
  import {ifStatementNode,blockStatementNode,expressionStatementNode,whileStatementNode,directiveNode} from "../ast/statement.js";
  import {variableDeclarationNode,variableDeclaratorNode} from "../ast/declaration.js";
}}

start = program;

additiveOP="🍎🍏🍏🍎" {return "+";} / "🍎🍏🍏🍏" {return "-";};
multipleOP="🍏🍎🍎🍎" {return "*";} / "🍏🍎🍎🍏" {return "/";} / "🍏🍎🍏🍎" {return "%";};
conditionOP="🍏🍎🍏🍏" {return "==";} / "🍏🍏🍎🍎" {return "<=";} / "🍏🍏🍎🍏" {return "<";} / "🍏🍏🍏🍎" {return ">";} / "🍏🍏🍏🍏" {return ">=";};
assignmentOP="🍎🍏🍎🍏" {return "=";};


printExpression = _ "🍎🍎🍎🍏" "(" _ expr:conditionExpression _ ")" _ {
      return {
          type: "CallExpression",
          callee: {
            type: "MemberExpression",
            object: identifierNode("console"),
            property: identifierNode("log"),
            computed: false,
            optional: false,
          },
          arguments: [expr],
          optional: false,
      };
  };

program = _ body:(directive/variableDeclaration/whileStatement/ifStatement/blockStatement/expressionStatement)* _ {
    return programNode(body);
  };

directive = _ '"' dire:$([^"\r\n]+) '"' ";" _ {
    return directiveNode(literalNode(dire),dire);
  };

whileStatement = _ "🍎🍎🍏🍎" _ "(" _ test:conditionExpression _ ")" _ body:(ifStatement/blockStatement/expressionStatement/whileStatement) _ {
    return whileStatementNode(test,body);
  };

ifStatement = _ "🍎🍎🍏🍏" _ "(" _ test:conditionExpression _ ")" _ consequent:(ifStatement/blockStatement/expressionStatement/whileStatement) _ alternate:("🍎🍏🍎🍎" _ body:(whileStatement/ifStatement/blockStatement/expressionStatement){return body;})? _ {
    return ifStatementNode(test,consequent,alternate);
  };

blockStatement = "{" _ body:(expressionStatement/ifStatement/whileStatement)+ _ "}" _ {
    return blockStatementNode(body);
  };

expressionStatement = _ expr:(assignmentExpression/conditionExpression/printExpression) _ ";" _ {
    return expressionStatementNode(expr);
  };

assignmentExpression = _ left:conditionExpression _ op:assignmentOP _ right:conditionExpression{
    return assignmentExpressionNode(op,left,right);
  };

variableDeclaration = _ "🍎🍎🍎🍎" _ declarator:variableDeclarator _ ";" _ {
    return variableDeclarationNode([declarator]);
  };

variableDeclarator= _ id:identifire _ init:("🍎🍏🍎🍏" _ value:conditionExpression _ {
          return value;
      })? {
          return variableDeclaratorNode(id, init);
      };

conditionExpression = _ left:additiveExpression _ op:conditionOP _ right:additiveExpression _ {
    return binaryExpressionNode(op,left,right);
  } / additiveExpression;

additiveExpression = _ left:multipleExpression _ tail:(op:additiveOP _ right:multipleExpression _ {
      return {op, right};
    })* {
      return tail.reduce((left, {op, right}) => {
        return binaryExpressionNode(op, left, right);
      }, left);
    };

multipleExpression= _ left:primary _ tail:(op:multipleOP _ right:primary _ {
      return {op, right};
    })* {
      return tail.reduce((left, {op, right}) => {
        return binaryExpressionNode(op, left, right);
      }, left);
    };

primary=_"(" _ expr:additiveExpression _ ")" _ {
    return expr;
  } /identifire / literal;

identifire = ident:$([a-zA-Z][a-zA-Z0-9]*) {
  return identifierNode(ident);
};

literal = value:(num:$[0-9]+{return Number(num);} / '"'_ str:$[^"\r\n]* _ '"' {return str}) {
  return literalNode(value);
};

_ = [ \t\n\r]*;

import { parse } from "./parser/parser.mjs";

const ast=parse("1🍎🍏🍏🍎2;");

console.log(JSON.stringify(ast,null,2));

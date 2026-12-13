import { parse } from "./parser/parser.mjs";

const ast=parse("AA");

console.log(JSON.stringify(ast,null,2));

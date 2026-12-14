import { parse } from "./parser/parser.mjs";
import {readFile,writeFile} from "node:fs/promises";
import {generate} from "astring";
import {basename, join} from "node:path";
import vm from "node:vm";
process.loadEnvFile(".env");
const INPUT_PATH = process.env.INPUT_PATH;
const OUTPUT_PATH = process.env.OUTPUT_PATH;

async function run(){
  try{
    if(INPUT_PATH!==undefined && OUTPUT_PATH!==undefined){
      const fileName = `${basename(INPUT_PATH, ".apple")}.js`;
      const data=await readFile(INPUT_PATH,"utf8");
      const ast=parse(data);
      console.log(JSON.stringify(ast,null,2));
      const formattedCode=generate(ast);
      await writeFile(join(OUTPUT_PATH,fileName),formattedCode,"utf8");
      console.log(formattedCode);
      vm.runInNewContext(formattedCode, {console});
    }
  }catch(err){
    console.error(err);
  }
}

run();

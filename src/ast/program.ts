import type {Program,Directive,Statement} from "estree";

export function programNode(body: (Directive|Statement)[]): Program{
  return {
    type: "Program",
    sourceType: "script",
    body
  };
};

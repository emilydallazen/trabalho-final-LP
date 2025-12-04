{
module Parser where 

import Lexer
}

%name parser
%tokentype { Token }
%error { parseError }

%token
  num    { TokenNum $$ }
  true   { TokenTrue }
  false  { TokenFalse }
  '+'    { TokenPlus }
  '*'    { TokenTimes }
  "&&"   { TokenAnd }
  "||"   { TokenOr }
  '('    { TokenLParen }
  ')'    { TokenRParen }
  '\\'   { TokenLambda }
  '->'   { TokenArrow }
  ':'    { TokenColon }
  '.'    { TokenDot }
  if     { TokenIf }
  then   { TokenThen }
  else   { TokenElse }
  var    { TokenVar $$ }
  Num    { TokenTNum }
  Bool   { TokenTBool }
  '['    { TokenLBracket }
  ']'    { TokenRBracket }
  ','    { TokenComma }
  head   { TokenHead }
  tail   { TokenTail }
  IsEmpty { TokenEmpty }

%right '->'
%left "||"
%left "&&"
%left '+' '*'
%left APP

%%

Expr : Atom                              { $1 }
     | Expr '+' Expr                     { Add $1 $3 }
     | Expr '*' Expr                     { Times $1 $3 }
     | Expr "&&" Expr                    { And $1 $3 }
     | Expr "||" Expr                    { Or $1 $3 }
     | if Expr then Expr else Expr       { If $2 $4 $6 }
     | '\\' var ':' Type '.' Expr        { Lam $2 $4 $6 }
     | Expr Atom %prec APP               { App $1 $2 }
     | '[' ListElements ']'              { ListL $2 }
     | '[' ']'                           { ListL [] }
     | Atom ':' Atom                     { ConsL $1 $3 }
     | head Expr                         { HeadL $2 }
     | tail Expr                         { TailL $2 }
     | IsEmpty Expr                       { IsEmptyL $2 }

Atom : num                               { Num $1 }
     | true                              { BTrue }
     | false                             { BFalse }
     | var                               { Var $1 }
     | '(' Expr ')'                      { Paren $2 }

Type : Num                               { TNum }
     | Bool                              { TBool }
     | Type '->' Type                    { TFun $1 $3 }
     | '(' Type ')'                      { $2 }
     | '[' Type ']'                      { TList $2 }

ListElements : Atom                      { [$1] }
             | Atom ',' ListElements     { $1 : $3 }

{
parseError :: [Token] -> a 
parseError _ = error "Syntax error!"
}
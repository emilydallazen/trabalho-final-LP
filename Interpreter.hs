module Interpreter where 

import Lexer 
import Parser 

isValue :: Expr -> Bool 
isValue BTrue  = True 
isValue BFalse = True 
isValue (Num _) = True 
isValue (Lam _ _ _) = True
isValue (ListL _) = True       
isValue (ConsL _ _) = True 
isValue _ = False 

subst :: String -> Expr -> Expr -> Expr 
subst x s y@(Var v) = if x == v then 
                        s 
                      else 
                        y 
subst x s (Num n) = (Num n)
subst x s BTrue = BTrue 
subst x s BFalse = BFalse 
subst x s (Lam y tp t1) = Lam y tp (subst x s t1)
subst x s (App t1 t2) = App (subst x s t1) (subst x s t2) 
subst x s (Add t1 t2) = Add (subst x s t1) (subst x s t2) 
subst x s (And t1 t2) = And (subst x s t1) (subst x s t2) 
subst x s (Or t1 t2) = Or (subst x s t1) (subst x s t2)
subst x s (Times t1 t2) = Times (subst x s t1) (subst x s t2)
subst x s (If e e1 e2) = If (subst x s e) (subst x s e1) (subst x s e2)
subst x s (Paren e) = Paren (subst x s e)

subst x s (ListL es) = ListL (substList x s es)
subst x s (ConsL e1 e2) = ConsL (subst x s e1) (subst x s e2)
subst x s (HeadL e) = HeadL (subst x s e)
subst x s (TailL e) = TailL (subst x s e)
subst x s (IsEmptyL e) = IsEmptyL (subst x s e)

substList :: String -> Expr -> [Expr] -> [Expr]
substList x s [] = []
substList x s (e:es) = (subst x s e) : (substList x s es)

step :: Expr -> Expr 
step (Add (Num n1) (Num n2)) = Num (n1 + n2)
step (Add (Num n1) e2) = let e2' = step e2
                           in Add (Num n1) e2' 
step (Add e1 e2) = Add (step e1) e2 
step (Times (Num n1) (Num n2)) = Num (n1 * n2)
step (Times (Num n1) e2) = let e2' = step e2
                             in Times (Num n1) e2' 
step (Times e1 e2) = Times (step e1) e2 
step (And BFalse e2) = BFalse 
step (And BTrue e2) = e2 
step (And e1 e2) = And (step e1) e2 
step (Or BTrue e2) = BTrue
step (Or BFalse e2) = e2
step (Or e1 e2) = Or (step e1) e2
step (If BTrue e1 e2) = e1
step (If BFalse e1 e2) = e2
step (If e e1 e2) = If (step e) e1 e2
step (Paren e) = e
step (App (Lam x tp e1) e2) = if (isValue e2) then 
                                subst x e2 e1 
                              else 
                                App (Lam x tp e1) (step e2)
step (App e1 e2) = App (step e1) e2

step (HeadL (ListL (e:_))) = e
step (HeadL e) = HeadL (step e)
step (TailL (ListL (_:es))) = ListL es
step (TailL e) = TailL (step e)
step (IsEmptyL (ListL [])) = BTrue
step (IsEmptyL (ListL _)) = BFalse
step (IsEmptyL e) = IsEmptyL (step e)

step (ConsL e1 e2) | isValue e1 && isValue e2 = 
                      case e2 of
                        ListL es -> ListL (e1:es)
                   | isValue e1 = ConsL e1 (step e2)
                   | otherwise = ConsL (step e1) e2

eval :: Expr -> Expr
eval e = if isValue e then 
           e
         else 
           eval (step e)

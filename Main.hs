module Main where

import Lexer
import Parser
import TypeChecker
import Interpreter
import System.IO

main :: IO ()
main = do
    putStrLn "=== Compilador Haskell ==="
    putStrLn "Digite suas expressões (ou 'quit' para sair):"
    putStrLn ""
    repl

repl :: IO ()
repl = do
    putStr "> "
    hFlush stdout
    input <- getLine
    if input == "quit" || input == "exit" || input == ":q"
        then putStrLn "Saindo..."
        else do
            processInput input
            repl

processInput :: String -> IO ()
processInput input
    | null (filter (not . (`elem` " \t\n")) input) = return () -- linha vazia
    | otherwise = do
        let tokens = lexer input
        let ast = parser tokens
        let typedAst = typecheck ast
        let result = eval typedAst
        putStrLn $ "Resultado: " ++ show result
        putStrLn ""

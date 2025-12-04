module Main where

import Lexer
import Parser
import TypeChecker
import Interpreter
import System.IO
import Control.Exception (catch, SomeException)

main :: IO ()
main = do
    putStrLn "=== Compilador de Lambda Cálculo Tipado ==="
    putStrLn "Digite suas expressões (ou 'quit' para sair):"
    putStrLn ""
    repl

repl :: IO ()
repl = do
    putStr "> "
    hFlush stdout
    input <- getLine
    if input `elem` ["quit", "exit", ":q"]
        then putStrLn "Saindo..."
        else do
            processInput input
            repl

processInput :: String -> IO ()
processInput input
    | null (filter (not . (`elem` " \t\n")) input) = return ()
    | otherwise = catch (processExpression input) handleError
  where
    handleError :: SomeException -> IO ()
    handleError e = putStrLn $ "Erro: " ++ show e ++ "\n"

processExpression :: String -> IO ()
processExpression input = do
    let tokens = lexer input
    putStrLn $ "Tokens: " ++ show tokens
    let ast = parser tokens
    putStrLn $ "AST: " ++ show ast
    case typeof [] ast of
        Just t -> do
            putStrLn $ "Tipo: " ++ show t
            let result = eval ast
            putStrLn $ "Resultado: " ++ show result
        Nothing -> putStrLn "Erro de tipo!"
    putStrLn ""

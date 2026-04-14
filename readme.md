
# Homework: extend your compiler with procedures and functions

In this assignment you need to extend the compiler from the previous homework.

Previously, your compiler supported:

- program header
- variable declarations
- assignments
- simple arithmetic with `+` and `-`

Now you need to add:

- procedures
- functions
- parameters
- local variables inside procedures/functions

Your compiler should still generate x86_64 assembly for our server, then call:

- `as` to assemble
- `ld` to link

As before, we should be able to build your compiler by simply running:

```sh
make
````

Your compiler should accept a source file as a command line argument:

```sh
./yourcompiler source.pas
```

If we compile `source.pas`, your compiler should generate:

* `source.s`
* `source.o`
* `source`

All of these steps should be done by your compiler.

---

## Language syntax

Use the following EBNF.

```ebnf
prg              = prgHeader varDefs { subroutineDecl }
                   "begin" statementSeq "end" "."

prgHeader        = "program" identifier ";"

varDefs          = [ "var" varSeq { varSeq } ]
varSeq           = identifier { "," identifier } ":" type ";"
type             = "integer" | "string"

subroutineDecl   = procedureDecl | functionDecl

procedureDecl    = "procedure" identifier [ formalParams ] ";"
                   varDefs
                   "begin" statementSeq
                   "end" identifier ";"

functionDecl     = "function" identifier [ formalParams ] ":" type ";"
                   varDefs
                   "begin" statementSeq
                   "end" identifier ";"

formalParams     = "(" paramSeq { ";" paramSeq } ")"
paramSeq         = identifier { "," identifier } ":" type

statementSeq     = { statement ";" }

statement        = assignment | procedureCall

assignment       = identifier ":=" operand [ mathOp operand ]

procedureCall    = identifier [ actualParams ]

actualParams     = "(" [ operand { "," operand } ] ")"

operand          = identifier | number | functionCall
functionCall     = identifier [ actualParams ]

mathOp           = "+" | "-"
```

---

## Notes about the grammar

1. `statementSeq` contains statements, and every statement ends with `;`.
2. `assignment` now uses:

```ebnf
identifier ":=" operand [ mathOp operand ]
```

which means that the arithmetic part is optional.

So all of these are valid:

```pascal
a := 5;
a := b;
a := b + 5;
a := b + a;
```

3. A procedure does not return a value.
4. A function does return a value.
5. For simplicity, you may treat function return value in one of these ways:

* by assigning to the function name inside the function body, or
* by using your own clearly documented internal convention

If you choose your own convention(like `return` word, explain it in your README.

If a function procedure does not return anything, compiler should report an error, this file should not be compiled.
Obviously it is required that if function is `function something`, then it should end with `end something`, other identifier can't be used there.
Use symbol table for such semantic checks. Speaking of which, next section.
---

## Semantic checks

Your compiler should perform semantic analysis and keep a symbol table.

At minimum, check the following:

1. Program name cannot be reused as a global variable name.
2. A variable cannot be declared twice in the same scope.
3. A procedure/function name cannot be declared twice in the same scope.
4. Parameter names cannot be repeated in the same parameter list.
5. Local variables cannot be declared twice in the same local scope.
6. Identifiers must be declared before use.
7. Procedure calls and function calls should use the correct number of arguments.

Extra points if you also check type consistency.

---

## Scope

You now have at least these scopes:

* global scope
* procedure/function scope

Parameters and local variables belong to the procedure/function scope.

---

## Code generation

Generated code should target the real CPU of our server: x86_64.

At minimum:

* program should compile and run
* assignments should work
* arithmetic with `+` and `-` should work
* procedures/functions should have their own local variables
* parameters should be passed correctly

As before, the result of the last calculation may be returned as the program exit code.

If you additionally implement output, for example by calling `write()` or by linking to libc, you will get extra points.

---

## Suggested implementation order

A good order is:

1. extend parser for procedure/function declarations
2. add nested scopes to symbol table
3. parse parameter lists
4. parse local variable declarations
5. generate labels / stack frames for subroutines
6. add calls with argument passing
7. add function return value handling

---

## What we will test

We will compile your compiler with `make`.

Then we will run something like:

```sh
./yourcompiler sample.pas
```

We expect it to generate assembly, assemble it, link it, and produce an executable.

We will test it with several different source files.

---

## Have fun


<p align="center">
  <img src="assets/banner.svg" width="100%" alt="Lexical Analyzer in C: first phase of a compiler, by Author Name. Reads input.c character by character, classifies tokens and reports line numbers and invalid tokens.">
</p>

<p align="center">
  <a href="lexer.c">Source code</a> &nbsp;&bull;&nbsp;
  <a href="#overview">Demo output</a> &nbsp;&bull;&nbsp;
  <a href="#how-to-run">Compile and run</a> &nbsp;&bull;&nbsp;
  <a href="https://github.com/YOUR-USERNAME">Author</a>
</p>

<img src="assets/divider.svg" width="100%" alt="">

## Overview

A lexical analyzer is the first phase of a compiler: it reads source code character by character, groups the characters into tokens and classifies each one. This project implements one in C. It reads `input.c`, prints every token with its line number and category, skips comments, and reports invalid or unterminated tokens.

<p align="center"><img src="assets/terminal.svg" width="100%" alt="Animated terminal: gcc main.c lexer.c -o lexer, then ./lexer, followed by sample output lines such as Line 4: int -&gt; Keyword and Line 6: 25 -&gt; Integer Constant."></p>

<sub>Excerpt of the sample output. The actual output depends on the contents and line numbers of your `input.c`.</sub>

<img src="assets/divider.svg" width="100%" alt="">

## Why This Project

<p align="center"><img src="assets/why.svg" width="100%" alt="Three cards. The problem it solves: raw source text must be split into classified tokens, with whitespace and comments removed and malformed input detected. Why this project: it makes the first compiler phase concrete in plain C. Where to use it: compiler design coursework, C practice, and as a starting point for later compiler phases."></p>

<details>
<summary><strong>Core logic (simplified excerpt)</strong></summary>

<br>

Simplified for readability. The real `lexer.c` also handles comments, the dot character, multi-character operators and all error reporting, and its helper names and signatures differ.

```c
void lexer(const char *filename)
{
    FILE *fp = fopen(filename, "r");
    if (fp == NULL)
    {
        printf("Unable to open file\n");
        return;
    }

    int ch, line = 1;

    while ((ch = fgetc(fp)) != EOF)
    {
        if (ch == '\n')
            line++;                           /* track line numbers          */
        else if (isspace(ch))
            continue;                         /* ignore whitespace           */
        else if (ch == '#')
            read_directive(fp, line);         /* #include, #define           */
        else if (ch == '"' || ch == '\'')
            read_literal(fp, ch, line);       /* string or character literal */
        else if (isdigit(ch))
            read_number(fp, ch, line);        /* validate numeric constants  */
        else if (isalpha(ch) || ch == '_')
            read_identifier(fp, ch, line);    /* keyword or identifier       */
        else if (is_operator_char(ch))
            read_operator(fp, ch, line);      /* comments and operators      */
        else if (is_special_symbol(ch))
            printf("Line %d: %c -> Special Symbol\n", line, ch);
        else
            printf("Line %d: %c -> Unknown character\n", line, ch);
    }

    fclose(fp);
}
```

</details>

<img src="assets/divider.svg" width="100%" alt="">

## Features

<p align="center"><img src="assets/features.svg" width="100%" alt="Ten features: keyword, identifier, operator, number, floating-point and literal recognition, preprocessor handling, comment handling, line number tracking and error detection."></p>

### Token Categories

| No. | Token Category | Examples |
|---|---|---|
| 1 | Keywords | `int`, `char`, `if`, `return`, `while` |
| 2 | Identifiers | `main`, `count`, `total`, `decimal` |
| 3 | Operators | `+`, `-`, `++`, `==`, `&&`, `<<=` |
| 4 | Special Symbols | `;`, `,`, `(`, `)`, `{`, `}` |
| 5 | Integer Constants | `10`, `075`, `0x1A`, `100ULL` |
| 6 | Floating-Point Constants | `12.5f`, `1.5e3`, `0x1.fp3` |
| 7 | Character Constants | `'A'`, `'\n'`, `L'A'` |
| 8 | String Literals | `"Hello"`, `L"Hello"`, `u8"Hello"` |
| 9 | Preprocessor Directives | `#include`, `#define` |

<img src="assets/divider.svg" width="100%" alt="">

## Technologies

<p align="center"><img src="assets/tech.svg" width="100%" alt="Technologies. Language and tools: C, GCC, Linux. File handling: fopen, fgetc, fclose, ungetc. String handling: strcmp, strlen, strchr. Character handling: isalpha, isdigit, isalnum, isspace, tolower. Concepts: pointers, arrays and strings, modular programming, loops, token validation, preprocessor directives, ASCII processing, compiler design."></p>

<img src="assets/divider.svg" width="100%" alt="">

## Error Handling and Validation

<p align="center"><img src="assets/rules.svg" width="100%" alt="Nine error conditions: unable to open file; invalid numeric constant; numeric constant too long; invalid character constant; unterminated string or character constant; constant too long; identifier too long; preprocessor directive too long; unterminated multi-line comment."></p>

<img src="assets/divider.svg" width="100%" alt="">

## Project Structure

<p align="center"><img src="assets/structure.svg" width="100%" alt="File tree of Lexical-Analyzer: main.c (entry point), lexer.c (analysis and validation), lexer.h (declarations), input.c (sample source), README.md, assets (SVG graphics) and a.out (compiled executable)."></p>

<img src="assets/divider.svg" width="100%" alt="">

## Architecture and Data Flow

<p align="center"><img src="assets/flow.svg" width="100%" alt="Data flow: input.c is opened and read with fgetc; each character is classified as directive, whitespace, literal, number, identifier or keyword, or operator or special symbol; the token, line number and category are displayed; the loop repeats until end of file, then the file is closed."></p>

<img src="assets/divider.svg" width="100%" alt="">

## How to Run

Place the file to analyze in the project directory as `input.c`, then compile and run:

```bash
gcc main.c lexer.c -o lexer
./lexer
```

<img src="assets/divider.svg" width="100%" alt="">

## Learning Outcomes

<p align="center"><img src="assets/learning.svg" width="100%" alt="Seven learning outcomes: how lexical analysis works in a compiler, how source code becomes tokens, how keywords and identifiers differ, how number formats are validated, how operators are identified by length, how comments and whitespace are handled, and how file handling and character processing combine in a C application."></p>

<img src="assets/divider.svg" width="100%" alt="">

<p align="center">
  <img src="assets/footer.svg" width="100%" alt="Footer with animated waves: Author Name, Lexical Analyzer in C.">
</p>

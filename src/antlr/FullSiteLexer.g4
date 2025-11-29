lexer grammar FullSiteLexer;

/*
-----------------------------------------
 DEFAULT MODE (HTML OUTSIDE TAGS)
-----------------------------------------
*/

HTML_COMMENT
    : '<!--' .*? '-->' -> skip
    ;

JINJA_EXPR_OPEN
    : '{{' -> pushMode(JINJA_EXPR_MODE)
    ;

JINJA_STMT_OPEN
    : '{%' -> pushMode(JINJA_STMT_MODE)
    ;

PY_BLOCK_OPEN
    : '<<<PY>>>' -> pushMode(PY_MODE)
    ;

HTML_TAG_OPEN
    : '<' -> pushMode(HTML_TAG_MODE)
    ;

HTML_TEXT
    : ~[<]+
    ;

/*
-----------------------------------------
 MODE: HTML_TAG_MODE
-----------------------------------------
*/

mode HTML_TAG_MODE;

TAG_SLASH_CLOSE
    : '/>' -> popMode
    ;

TAG_CLOSE
    : '>'  -> popMode
    ;

TAG_SLASH
    : '/'
    ;

HTML_TAG_NAME
    : [a-zA-Z_:][a-zA-Z0-9:._-]*
    ;

ATTR_CLASS
    : 'class'
    ;

ATTR_ID
    : 'id'
    ;

HTML_ATTR_NAME
    : [a-zA-Z_:][a-zA-Z0-9:._-]*
    ;

EQUALS
    : '='
    ;

ATTR_STRING
    : '"' (~["])* '"'
    ;

WS
    : [ \t\r\n]+ -> skip
    ;

STYLE_OPEN
    : 'style'   -> pushMode(CSS_MODE)
    ;

/*
-----------------------------------------
 MODE: CSS_MODE
-----------------------------------------
*/
mode CSS_MODE;

CSS_CLOSE_BRACE
    : '}' -> popMode
    ;

CSS_OPEN_BRACE
    : '{'
    ;

CSS_COLON
    : ':'
    ;

CSS_SEMI
    : ';'
    ;

CSS_PROPERTY
    : [a-zA-Z-]+
    ;

CSS_VALUE
    : ~[;{}\r\n]+
    ;

CSS_WS
    : [ \t\r\n]+ -> skip
    ;

/*
-----------------------------------------
 MODE: JINJA_EXPR_MODE
-----------------------------------------
*/
mode JINJA_EXPR_MODE;

JINJA_EXPR_CLOSE
    : '}}' -> popMode
    ;

JINJA_STRING
    : '"' (~["])* '"'
    ;

JINJA_ID
    : [a-zA-Z_][a-zA-Z0-9_]*
    ;

JINJA_DOT
    : '.'
    ;

JINJA_OP
    : [+\-*/%]
    ;

JINJA_NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

JINJA_WS
    : [ \t\r\n]+ -> skip
    ;

/*
-----------------------------------------
 MODE: JINJA_STMT_MODE
-----------------------------------------
*/
mode JINJA_STMT_MODE;

JINJA_STMT_CLOSE
    : '%}' -> popMode
    ;

JINJA_STMT_ID
    : [a-zA-Z_][a-zA-Z0-9_]*
    ;

JINJA_STMT_STRING
    : '"' (~["])* '"'
    ;

JINJA_STMT_OP
    : [+\-*/%]
    ;

JINJA_STMT_NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

JINJA_STMT_DOT
    : '.'
    ;

JINJA_STMT_WS
    : [ \t\r\n]+ -> skip
    ;

/*
-----------------------------------------
 MODE: PY_MODE
-----------------------------------------
*/
mode PY_MODE;

PY_BLOCK_CLOSE
    : '<<<ENDPY>>>' -> popMode
    ;

PY_TEXT
    : .+?
    ;

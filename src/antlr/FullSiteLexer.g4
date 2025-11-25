lexer grammar FullSiteLexer;

// ========================================================
// BASE MODE
// ========================================================

JINJA_EXPR_START:  '{{'     -> pushMode(JINJA_EXPR_MODE);
JINJA_STMT_START:  '{%'     -> pushMode(JINJA_STMT_MODE);

HTML_TAG_OPEN:     '<'      -> pushMode(HTML_TAG_MODE);
HTML_TEXT:         ~[<{]+   ;
PY_START: '<<<PY>>>' -> pushMode(PYTHON_MODE);

WS: [ \t\r\n]+ -> skip;


// ========================================================
// HTML TAG MODE
// ========================================================
mode HTML_TAG_MODE;

TAG_CLOSE:      '>'      -> popMode;
TAG_SLASH_CLOSE:'/>'     -> popMode;
TAG_SLASH:      '/'      ;

EQUALS: '=';

HTML_HTML:  'html';
HTML_HEAD:  'head';
HTML_BODY:  'body';
HTML_DIV:   'div';
HTML_SPAN:  'span';
HTML_A:     'a';
HTML_IMG:   'img';
HTML_P:     'p';
HTML_H1:    'h1';
HTML_H2:    'h2';
HTML_H3:    'h3';
HTML_UL:    'ul';
HTML_LI:    'li';


ATTR_CLASS:   'class';
ATTR_ID:      'id';
ATTR_STYLE:   'style';
ATTR_SRC:     'src';
ATTR_HREF:    'href';
ATTR_ALT:     'alt';

HTML_ATTR_NAME: [a-zA-Z_:][a-zA-Z0-9_:-]*;


ATTR_STRING:
      '"' (~["])* '"'
    | '\'' (~['])* '\''
    ;


// ========================================================
// JINJA2 EXPRESSION MODE: {{ ... }}
// ========================================================
JINJA_STRING
    : '"' (~["])* '"'
    | '\'' (~['])* '\''
    ;
mode JINJA_EXPR_MODE;

JINJA_EXPR_END: '}}' -> popMode;

JINJA_DOT:      '.';
JINJA_COMMA:    ',';
JINJA_COLON:    ':';
JINJA_LP:       '(';
JINJA_RP:       ')';
JINJA_OP_EQ:      '==';
JINJA_OP_NEQ:     '!=';
JINJA_OP_LTE:     '<=';
JINJA_OP_GTE:     '>=';
JINJA_OP_LT:      '<';
JINJA_OP_GT:      '>';
JINJA_PLUS:     '+';
JINJA_MINUS:    '-';
JINJA_MUL:      '*';
JINJA_DIV:      '/';

JINJA_INT:      [0-9]+;
JINJA_ID:       [a-zA-Z_][a-zA-Z0-9_]*;




// ========================================================
// JINJA2 STATEMENT MODE: {% ... %}
// ========================================================
mode JINJA_STMT_MODE;

JINJA_STMT_END: '%}' -> popMode;

JINJA_FOR:      'for';
JINJA_END_FOR:  'endfor';
JINJA_IF:       'if';
JINJA_ELIF:     'elif';
JINJA_ELSE:     'else';
JINJA_END_IF:   'endif';

JINJA_IN:       'in';

JINJA_STMT_ID:  [a-zA-Z_][a-zA-Z0-9_]*;
JINJA_STMT_INT: [0-9]+;

JINJA_STMT_EQ:      '==';
JINJA_STMT_NEQ:     '!=';
JINJA_STMT_LTE:     '<=';
JINJA_STMT_GTE:     '>=';
JINJA_STMT_LT:      '<';
JINJA_STMT_GT:      '>';
JINJA_STMT_COLON: ':';
JINJA_STMT_LP: '(';
JINJA_STMT_RP: ')';



// ========================================================
// INLINE CSS MODE (triggered only inside style="...")
// ========================================================

STYLE_OPEN: '"' -> pushMode(CSS_MODE) ;


mode CSS_MODE;

STYLE_CLOSE: '"' -> popMode;

CSS_COLOR:           'color';
CSS_BACKGROUND:      'background';
CSS_BACKGROUND_COLOR:'background-color';
CSS_MARGIN:          'margin';
CSS_PADDING:         'padding';
CSS_WIDTH:           'width';
CSS_HEIGHT:          'height';
CSS_DISPLAY:         'display';
CSS_FLEX:            'flex';
CSS_FONT_SIZE:       'font-size';
CSS_FONT_WEIGHT:     'font-weight';

CSS_COLON: ':';
CSS_SEMI:  ';';
CSS_HASH:  '#';

// CSS values
CSS_NUMBER: [0-9]+ ('px'|'rem'|'%' )?;
CSS_IDENT:  [a-zA-Z_][a-zA-Z0-9_-]*;


// ========================================================
// PYTHON MODE
// ========================================================
mode PYTHON_MODE;

PY_END: '<<<PY-END>>>' -> popMode;


PY_DEF:       'def';
PY_RETURN:    'return';
PY_FOR:       'for';
PY_WHILE:     'while';
PY_IF:        'if';
PY_ELSE:      'else';
PY_ELIF:      'elif';
PY_IN:        'in';
PY_IMPORT:    'import';
PY_FROM:      'from';
PY_CLASS:     'class';


PY_ID:        [a-zA-Z_][a-zA-Z0-9_]*;
PY_INT:       [0-9]+;

PY_STRING:
      '"' (~["])* '"'
    | '\'' (~['])* '\''
    ;

PY_EQ:       '==';
PY_NEQ:      '!=';
PY_LTE:      '<=';
PY_GTE:      '>=';
PY_LT:       '<';
PY_GT:       '>';
PY_PLUS:     '+';
PY_MINUS:    '-';
PY_MUL:      '*';
PY_DIV:      '/';
PY_ASSIGN: '=';
PY_LP: '(';
PY_RP: ')';

PY_NEWLINE:   [\r\n]+ -> skip;
PY_WS:        [ \t]+ -> skip;

PY_OTHER:     . ;
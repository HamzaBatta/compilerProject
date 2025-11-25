parser grammar TemplateParser;

options { tokenVocab=FullSiteLexer; }

// ----------------------
// ROOT
// ----------------------
template
    : element+ EOF                           #templateRoot
    ;

// ----------------------
// ELEMENTS
// ----------------------
element
    : htmlElement                             #htmlElementNode
    | cssBlock                                #cssBlockNode
    | jinjaExpression                         #jinjaExpressionNode
    | jinjaStatement                          #jinjaStatementNode
    | pythonBlock                             #pythonBlockNode
    | HTML_TEXT                               #textNode
    ;

// ------------------------------------------------------------
// HTML
// ------------------------------------------------------------
htmlElement
    : htmlOpenTag element* htmlCloseTag       #htmlElementFull
    ;

// open tag: '<' TAGNAME (attrs)* '>'
htmlOpenTag
    : HTML_TAG_OPEN
      htmlTagName
      ( htmlAttribute )*
      TAG_CLOSE
      #htmlOpenTagNode
    ;

// close tag: '</' TAGNAME '>'
htmlCloseTag
    : HTML_TAG_OPEN TAG_SLASH htmlTagName TAG_CLOSE
      #htmlCloseTagNode
    ;

// tag name alternatives (use the explicit tag tokens from lexer)
htmlTagName
    : HTML_HTML
    | HTML_HEAD
    | HTML_BODY
    | HTML_DIV
    | HTML_SPAN
    | HTML_A
    | HTML_IMG
    | HTML_P
    | HTML_H1
    | HTML_H2
    | HTML_H3
    | HTML_UL
    | HTML_LI
    ;

// attributes: either a known attribute token or a generic name
htmlAttribute
    : ( ATTR_CLASS
      | ATTR_ID
      | ATTR_STYLE
      | ATTR_SRC
      | ATTR_HREF
      | ATTR_ALT
      | HTML_ATTR_NAME
      )
      ( EQUALS ATTR_STRING )?                 #htmlAttributeAssigned
    ;

// ------------------------------------------------------------
// INLINE CSS (style="...") — we only parse declarations inside the style value
// STYLE_OPEN and STYLE_CLOSE are handled by the lexer to enter/exit CSS_MODE
// ------------------------------------------------------------
cssBlock
    : STYLE_OPEN cssDeclarationList STYLE_CLOSE   #cssBlockFull
    ;

cssDeclarationList
    : ( cssDeclaration ( CSS_SEMI cssDeclaration )* (CSS_SEMI)? )?    #cssDeclarationListFull
    ;

cssDeclaration
    : cssProperty CSS_COLON cssValue              #cssDeclarationFull
    ;

// property name alternatives (explicit tokens from lexer)
cssProperty
    : CSS_COLOR
    | CSS_BACKGROUND
    | CSS_BACKGROUND_COLOR
    | CSS_MARGIN
    | CSS_PADDING
    | CSS_WIDTH
    | CSS_HEIGHT
    | CSS_DISPLAY
    | CSS_FLEX
    | CSS_FONT_SIZE
    | CSS_FONT_WEIGHT
    | CSS_IDENT
    ;

// value alternatives
cssValue
    : CSS_NUMBER
    | CSS_IDENT
    | ( CSS_HASH CSS_IDENT )
    ;

// ------------------------------------------------------------
// JINJA2 EXPRESSIONS {{ ... }}
// ------------------------------------------------------------
jinjaExpression
    : JINJA_EXPR_START jinjaExprContent JINJA_EXPR_END    #jinjaExpressionFull
    ;

jinjaExprContent
    : jinjaAtom ( jinjaExprOperator jinjaAtom )*         #jinjaExpressionOperation
    ;

jinjaAtom
    : JINJA_ID         #jinjaIdAtom
    | JINJA_INT        #jinjaIntAtom
    | JINJA_STRING     #jinjaStringAtom
    | JINJA_LP jinjaExprContent JINJA_RP  #jinjaParenExpr
    ;

jinjaExprOperator
    : JINJA_OP_EQ
    | JINJA_OP_NEQ
    | JINJA_OP_LTE
    | JINJA_OP_GTE
    | JINJA_OP_LT
    | JINJA_OP_GT
    | JINJA_PLUS
    | JINJA_MINUS
    | JINJA_MUL
    | JINJA_DIV
    ;

// ------------------------------------------------------------
// JINJA2 STATEMENTS {% ... %}
// ------------------------------------------------------------
jinjaStatement
    : JINJA_STMT_START jinjaStmtContent JINJA_STMT_END   #jinjaStatementFull
    ;

jinjaStmtContent
    : jinjaStmtAtom ( jinjaStmtOperator jinjaStmtAtom )*    #jinjaStatementOperation
    ;

jinjaStmtAtom
    : JINJA_STMT_ID     #jinjaStmtId
    | JINJA_STMT_INT    #jinjaStmtInt
    | JINJA_STRING      #jinjaStmtString
    | JINJA_STMT_LP jinjaStmtContent JINJA_STMT_RP #jinjaStmtParen
    ;

jinjaStmtOperator
    : JINJA_STMT_EQ
    | JINJA_STMT_NEQ
    | JINJA_STMT_LTE
    | JINJA_STMT_GTE
    | JINJA_STMT_LT
    | JINJA_STMT_GT
    ;

// ------------------------------------------------------------
// PYTHON BLOCKS (entered with PY_START ... exited with PY_END)
// ------------------------------------------------------------
pythonBlock
    : PY_START pythonStatement* PY_END                    #pythonBlockFull
    ;

pythonStatement
    : pythonAssignment                                    #pythonAssignmentStmt
    | pythonExpr                                          #pythonExpressionStmt
    ;

pythonAssignment
    : PY_ID PY_ASSIGN pythonExpr                          #pythonAssignmentFull
    ;

pythonExpr
    : pythonAtom ( pythonOperator pythonAtom )*           #pythonExpressionOperation
    ;

pythonAtom
    : PY_ID            #pythonId
    | PY_INT           #pythonInt
    | PY_STRING        #pythonString
    | PY_LP pythonExpr PY_RP  #pythonParen
    ;

pythonOperator
    : PY_EQ
    | PY_NEQ
    | PY_LTE
    | PY_GTE
    | PY_LT
    | PY_GT
    | PY_PLUS
    | PY_MINUS
    | PY_MUL
    | PY_DIV
    ;

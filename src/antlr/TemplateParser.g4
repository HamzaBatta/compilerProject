parser grammar TemplateParser;

options { tokenVocab=FullSiteLexer; }

// ----------------------
// ROOT
// ----------------------
template
    : elements+=element* EOF                                #templateRoot
    ;

// ----------------------
// ELEMENTS
// ----------------------
element
    : htmlElement                                           #htmlElementNode
    | jinjaExpression                                       #jinjaExpressionNode
    | jinjaStatement                                        #jinjaStatementNode
    | pythonBlock                                           #pythonBlockNode
    | HTML_TEXT                                             #textNode
    ;

// ----------------------
// HTML
// ----------------------
htmlElement
    : htmlOpenTag content+=element* htmlCloseTag            #htmlElementFull
    | htmlSelfClosingTag                                    #htmlSelfClosing
    ;

htmlOpenTag
    : HTML_TAG_OPEN name=tagName attrs+=htmlAttribute* TAG_CLOSE
      #htmlOpenTagNode
    ;

htmlCloseTag
    : HTML_TAG_OPEN TAG_SLASH name=tagName TAG_CLOSE
      #htmlCloseTagNode
    ;

htmlSelfClosingTag
    : HTML_TAG_OPEN name=tagName attrs+=htmlAttribute* TAG_SLASH_CLOSE
      #htmlSelfClosingNode
    ;

tagName
    : HTML_TAG_NAME                                          #tagNameNode
    ;

htmlAttribute
    : name=(ATTR_CLASS
           | ATTR_ID
           | STYLE_OPEN
           | HTML_ATTR_NAME
           )
      ( EQUALS value=ATTR_STRING )?                          #htmlAttributeAssigned
    ;

// ----------------------
// JINJA EXPRESSIONS {{ ... }}
// ----------------------
jinjaExpression
    : start=JINJA_EXPR_OPEN content=jinjaExprContent end=JINJA_EXPR_CLOSE
      #jinjaExpressionFull
    ;

jinjaExprContent
    : parts+=jinjaExprItem ( ops+=JINJA_OP parts+=jinjaExprItem )*   #jinjaExpressionOperation
    ;

jinjaExprItem
    : JINJA_ID                        #jinjaId
    | JINJA_NUMBER                    #jinjaNumber
    | JINJA_STRING                    #jinjaString
    | JINJA_DOT                       #jinjaDot
    ;

// ----------------------
// JINJA STATEMENTS {% ... %}
// ----------------------
jinjaStatement
    : start=JINJA_STMT_OPEN content=jinjaStmtContent end=JINJA_STMT_CLOSE
      #jinjaStatementFull
    ;

jinjaStmtContent
    : parts+=jinjaStmtItem ( ops+=JINJA_STMT_OP parts+=jinjaStmtItem )*   #jinjaStatementOperation
    ;

jinjaStmtItem
    : JINJA_STMT_ID                   #jinjaStmtId
    | JINJA_STMT_NUMBER               #jinjaStmtNumber
    | JINJA_STMT_STRING               #jinjaStmtString
    | JINJA_STMT_DOT                  #jinjaStmtDot
    ;

// ----------------------
// PYTHON BLOCK (mode-driven)
// ----------------------
pythonBlock
    : start=PY_BLOCK_OPEN body=PY_TEXT end=PY_BLOCK_CLOSE        #pythonBlockFull
    ;

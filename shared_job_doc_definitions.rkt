#lang racket
;#lang scribble/acmart

;@(require scribble/text)
;@(require racket)
;@(require (for-label racket))
(require racket/date)
;@(require scribble/core)
;@(require calendar)
;@(require web-server/templates)
;@;(require github-api)
;@(require scribble/html)


(require scribble/text
  racket
  racket/format
  racket/date
  (for-label racket)
  scribble/core

  web-server/templates
  scribble/html-properties          
  scribble/latex-properties
  (only-in scribble/core style)
  (only-in scribble/html-properties attributes)
  (only-in html make-div)
)

;@stylesheet["custom-style.css"]

;(provide ui-literal)

;===============================
(define  BrightGreenMeansGoFast
   (make-style "TextHighlightBrightGreen"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))   

(define BrightYellowMeansRememberThis
   (make-style "TextHighlightBrightYellow"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))

(define LightGreyMeansCodeLiteral
   (make-style "TextHighlightLightGrey"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))

(define PinkForAnIssue
   (make-style "TextHighlightBrightPink"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))

(define LightBlueMeansCodeLiteral
   (make-style "TextHighlightLightBlue"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))

(define ReverseColorsCodeBlock
   (make-style "TextWhiteOnBlackBackground"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           (make-tex-addition "inbox.tex"))))


;===============================

;@elem[#:class "highlight"]{This text will have a yellow background.}


;   (style #f (list (attributes '((target . "_blank"))))))
;    @elem[#:style LightGreyMeansCodeLiteral]{![}
 
; Macros to conditionally include literal text.
; Each of these should return `text`,
; or (void) for nothing
(define-syntax-rule (when-alpha text)
  text)
(define-syntax-rule (when-beta text)
  (void))

; Macros to conditionally include a .scrbl file
; Each of these should return include-section,
; or (void) for nothing
(require scribble/base) ;for include-section
(define-syntax-rule (when-alpha/include mod-path)
  (include-section mod-path))
(define-syntax-rule (when-beta/include mod-path)
  (void)) ;(include-section mod-path))

; Second instance of above, to modify to "private" and "public".

(define-syntax-rule (when-private text)
  (void)) ;text) @; The value inside paren should be either 'text' or '(void)' (sans quotes)
(define-syntax-rule (when-public text)
  text ) ; (void))
   
; Macros to conditionally include a .scrbl file
; Each of these should return include-section,
; or (void) for nothing
; @(require scribble/base) @;for include-section @; no need to re-require
(define-syntax-rule (when-private/include mod-path)
  (include-section mod-path))
(define-syntax-rule (when-public/include mod-path)
  (void) #;(include-section mod-path))


;@(define my-cal calendar)




(define new-window-style
   (style #f (list (attributes '((target . "_blank"))))))

;@(define plain-dot
;   (\.))

;@(define at-symbol
;    (display (bytes 64)) )
    ;(racketfont "@") )

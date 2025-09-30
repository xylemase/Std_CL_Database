#lang scribble/manual
#lang scribble/manual

@(require(for-label "./shared_job_doc_definitions.rkt"))

@;(require scribble/text)
@;(require racket)
@;@(require (for-label racket))
@;(require racket/date)
@;@(require scribble/core)
@;@(require calendar)
@;@(require web-server/templates)
@;@;(require github-api)
@;@(require scribble/html)

@(require scribble/text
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


@; The next two blocks, and the use of the defined new-window-style come from: 
@; https://groups.google.com/forum/#!topic/racket-users/u-9n7x0o8SQ:
@;require(scribble/core)
@;require(scribble/html-properties)


@(define new-window-style
   (style #f (list (attributes '((target . "_blank"))))))


@(define currentDate (date->string (current-date) #t))
@(define version_string (string-join (list "0.1  (edition: " currentDate ")")))

@title["Standard Contract Language Database\
" #:version @version_string]

@author{Marty Gipson}

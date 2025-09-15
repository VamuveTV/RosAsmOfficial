TITLE EquateResolver

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    Nested Equate Resolver - Ludwig Haehne <wkx@gmx.li>
    
    Substitute nested equates by its values in the equate table to reduce compilation time
    and memory requirements.
;;
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
[EquateInflation: B$
"Buffer overrun because of equate inflation detected!

Put expressions inside your equates in brackets to
allow the parser to merge them.

e.g. write [B (A+4)] instead of [B A+4]" 0]

[BackwardNesting: B$
"Maximum equate nesting level exceeded! 
Declare equates *before* you reuse them in other equates!" 0]

[CyclicDependancy: B$ "Cyclic dependency detected!" 0]

[CompilationStopped: B$ 'Compilation stopped' 0]
;;
____________________________________________________________________________________________

; This proc resolves nested equates. It scans all equates texts for other nested equates
; and unfolds these into a new buffer. It uses a mixture of iteration and "fake recursion".
; It makes a linear scan of the equate list and replaces nested equates with its value. If
; a not yet scanned equate is found (e.g. [B A+1, A 1]), it saves the current scan position
; on the stack and proceeds with the nested equate.
; To reduce size and compilation time expressions (which contain '(..)') are merged finally.

; Possible Optimizations:
; * merge expressions without brackets e.g. EBP+4+4+...+4 -> EBP+020
; * faster execution path for plain number equates (no nesting, no operators)

; Buffer where the substituted equate contents are stored
;[EquateSubstitutes: ? EquateSubstitutesPtr: ? EquateSubstitutesLimit: ?]

; Remember in case of relocation
;[LastEquateList: ? LastEquateListPtr: ?]

; The proc works in this way:
;
; For each equate e in E
;   For each token t in e
;     If IsEquate(t)
;       If IsResolved(t)
;         Substitute t
;       Else
;         Resolve(t)
;       End
;     End
;   Next
;   Merge(e)
; Next




































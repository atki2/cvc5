; COMMAND-LINE: --solve-bv-as-int=sum
; EXPECT: unsat
; bvcomp inside concat, so that bv-to-bool does not remove it
(set-logic QF_BV)
(declare-const a (_ BitVec 4))
(declare-const b (_ BitVec 4))
(declare-const x (_ BitVec 3))
(assert (= (concat (bvcomp a b) x) #b1000))
(assert (not (= a b)))
(check-sat)

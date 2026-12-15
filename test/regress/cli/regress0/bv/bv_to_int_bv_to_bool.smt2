; COMMAND-LINE: --solve-bv-as-int=sum
; COMMAND-LINE: --bv-to-bool
; EXPECT: unsat
; operators on bit-vectors of size 1, which bv-to-bool lifts to Booleans
(set-logic QF_BV)
(declare-const a (_ BitVec 1))
(declare-const b (_ BitVec 1))
(declare-const c (_ BitVec 1))
(declare-const x (_ BitVec 4))
(assert (= (bvand a b) #b1))
(assert (= (bvor (bvnot a) c) (bvxor b c a)))
(assert (= c #b1))
(assert (= (ite (= a c) b #b0) (bvcomp x #b0011)))
(assert (not (= x #b0011)))
(check-sat)

(target "sys.shen")

(insert-after bifrost-check-thaw thaw)
(define bifrost-check-thaw
  -> (= (let X 41 (thaw (freeze (+ X 1)))) 42))

(insert-after bifrost-check-reverse reverse)
(define bifrost-check-reverse
  -> (= (reverse [1 2 3]) [3 2 1]))

(insert-after (call if) bifrost-check-reverse)
(if (and (bifrost-check-thaw) (bifrost-check-reverse))
    (output "BIFROST-PASS shen-forth ~A~%" (version))
    (simple-error "shen-forth kernel contract failed"))

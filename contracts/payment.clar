;; A simple payment tracker contract

(define-map payments
  ((user principal))
  ((amount uint))
)

(define-public (make-payment (amount uint))
  (begin
    (map-set payments
      ((user tx-sender))
      ((amount amount))
    )
    (ok amount)
  )
)

(define-read-only (get-payment (user principal))
  (ok (map-get? payments ((user user))))
)

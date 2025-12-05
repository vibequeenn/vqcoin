;; title: vqcoin
;; version: 1.0.0
;; summary: A simple fungible token example implemented in Clarity
;; description: vqcoin is a fungible token with owner-controlled minting and basic transfer functionality.

;; ------------------------------------------------------------
;; constants
;; ------------------------------------------------------------

(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))
(define-constant ERR-INVALID-AMOUNT (err u102))

;; ------------------------------------------------------------
;; data maps & vars
;; ------------------------------------------------------------

(define-data-var total-supply uint u0)

(define-map balances
  { owner: principal }
  { balance: uint }
)

;; ------------------------------------------------------------
;; private helpers
;; ------------------------------------------------------------

(define-private (is-owner (who principal))
  (is-eq who CONTRACT-OWNER)
)

(define-private (get-balance-or-zero (who principal))
  (default-to
    { balance: u0 }
    (map-get? balances { owner: who })
  )
)

;; ------------------------------------------------------------
;; public functions
;; ------------------------------------------------------------

(define-public (mint (recipient principal) (amount uint))
  (begin
    (if (not (is-owner tx-sender))
      ERR-NOT-AUTHORIZED
      (if (is-eq amount u0)
        ERR-INVALID-AMOUNT
        (let
          (
            (current (get-balance-or-zero recipient))
            (current-balance (get balance current))
            (new-balance (+ current-balance amount))
            (current-supply (var-get total-supply))
          )
          (begin
            (map-set balances { owner: recipient } { balance: new-balance })
            (var-set total-supply (+ current-supply amount))
            (ok true)
          )
        )
      )
    )
  )
)

(define-public (transfer (recipient principal) (amount uint))
  (let
    (
      (sender tx-sender)
      (sender-entry (get-balance-or-zero sender))
    )
    (if (is-eq amount u0)
      ERR-INVALID-AMOUNT
      (if (< (get balance sender-entry) amount)
        ERR-INSUFFICIENT-BALANCE
        (let
          (
            (recipient-entry (get-balance-or-zero recipient))
            (sender-new-balance (- (get balance sender-entry) amount))
            (recipient-new-balance (+ (get balance recipient-entry) amount))
          )
          (begin
            (map-set balances { owner: sender } { balance: sender-new-balance })
            (map-set balances { owner: recipient } { balance: recipient-new-balance })
            (ok true)
          )
        )
      )
    )
  )
)

;; ------------------------------------------------------------
;; read-only functions
;; ------------------------------------------------------------

(define-read-only (get-balance (owner principal))
  (get balance (get-balance-or-zero owner))
)

(define-read-only (get-total-supply)
  (var-get total-supply)
)

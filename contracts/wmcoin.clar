;; wmcoin: a simple fungible token example
;; - fixed total supply minted to the deployer on initialization
;; - standard SIP-010 interface: transfer, get-balance, get-total-supply, etc.

(define-fungible-token wmcoin)

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

;; data vars
(define-data-var total-supply uint u0)

;; Initialize the token by minting the entire supply to the caller.
;; This can only be called once; subsequent calls will fail.
(define-public (initialize (supply uint))
    (begin
        (asserts! (is-eq (var-get total-supply) u0) ERR-NOT-AUTHORIZED)
        (try! (ft-mint? wmcoin supply tx-sender))
        (var-set total-supply supply)
        (ok true)))

;; === SIP-010 standard functions ===

(define-public (transfer (amount uint) (sender principal) (recipient principal))
    (begin
        (asserts! (is-eq tx-sender sender) ERR-NOT-AUTHORIZED)
        (match (ft-transfer? wmcoin amount sender recipient)
            result (ok result)
            err   ERR-INSUFFICIENT-BALANCE)))

(define-read-only (get-name)
    (ok "wmcoin"))

(define-read-only (get-symbol)
    (ok "WMC"))

(define-read-only (get-decimals)
    (ok u6))

(define-read-only (get-balance (owner principal))
    (ok (ft-get-balance wmcoin owner)))

(define-read-only (get-total-supply)
    (ok (var-get total-supply)))

(define-read-only (get-token-uri)
    (ok (some "https://example.com/wmcoin/metadata.json")))

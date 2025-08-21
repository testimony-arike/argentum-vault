;; Title:
;; Argentum Vault - Resilient Decentralized Credit Market
;;
;; Summary:
;; Argentum Vault is a self-governing, fully on-chain credit system 
;; enabling permissionless borrowing and lending with dynamic risk 
;; controls, transparent interest accrual, and community-driven 
;; liquidation safeguards. 
;;
;; Description:
;; Argentum Vault introduces a trust-minimized lending engine built 
;; for predictable safety and capital efficiency. By enforcing 
;; collateralization rules directly in the contract state machine, 
;; the protocol ensures that borrowing and repayment flows remain 
;; fully auditable, predictable, and resistant to manipulation.
;;
;; Core Innovations:
;; - Predictable Risk Envelope: Automated collateral monitoring with 
;;   real-time liquidation triggers based on protocol-set thresholds. 
;; - Dynamic Interest Accrual: Block-based compounding ensures 
;;   accuracy and precision across every position. 
;; - Transparent Fee Capture: Protocol sustainability via embedded 
;;   fee routing and tracked distributions. 
;; - On-Chain Analytics: Built-in health checks and market snapshots 
;;   for ecosystem dashboards, auditors, and front-ends.
;; - Governance Safeguards: Circuit breakers and pause functions for 
;;   emergent scenarios without compromising decentralization.
;;
;; The Argentum Vault architecture is designed to balance 
;; efficiency, transparency, and security-creating a credit market 
;; where every loan, repayment, and liquidation is verifiable on-chain.
;;
;; Technical Specification

(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u401))
(define-constant ERR-INSUFFICIENT-BALANCE (err u402))
(define-constant ERR-INVALID-AMOUNT (err u403))
(define-constant ERR-INSUFFICIENT-COLLATERAL (err u404))
(define-constant ERR-LOAN-NOT-FOUND (err u405))
(define-constant ERR-LOAN-ALREADY-EXISTS (err u406))
(define-constant ERR-MATH-OVERFLOW (err u407))
(define-constant ERR-LOAN-NOT-LIQUIDATABLE (err u408))
(define-constant ERR-LOAN-NOT-REPAYABLE (err u409))
(define-constant ERR-INVALID-LOAN-ID (err u410))

;; Configuration constants
(define-constant COLLATERAL-RATIO u150) ;; 150% minimum collateral ratio
(define-constant LIQUIDATION-THRESHOLD u130) ;; 130% liquidation threshold
(define-constant INTEREST-RATE-YEARLY u50) ;; 5.0% annual interest (scaled by 10)
(define-constant BLOCKS-PER-YEAR u52560) ;; ~10 minute blocks, 365 days
(define-constant INTEREST-RATE-PER-BLOCK (/ (* INTEREST-RATE-YEARLY u100000) (* BLOCKS-PER-YEAR u1000)))
(define-constant PROTOCOL-FEE-PERCENT u10) ;; 1.0% protocol fee from interest (scaled by 10)

;; Data structures
(define-map user-deposits
  principal
  uint
)
(define-map total-deposits
  uint
  uint
)
;; [height, amount]
(define-map protocol-fees
  uint
  uint
)
;; [height, amount]

;; Loan tracking
(define-map loans
  { loan-id: uint }
  {
    borrower: principal,
    collateral-amount: uint,
    loan-amount: uint,
    interest-accumulated: uint,
    creation-height: uint,
    last-interest-height: uint,
    status: (string-ascii 20),
  }
)

(define-map user-loans
  principal
  (list 20 uint)
)
;; Maps user to list of their loan IDs

(define-data-var loan-nonce uint u0)
(define-data-var total-collateral uint u0)
(define-data-var total-borrowed uint u0)
(define-data-var paused bool false)

;; Administrative functions
(define-public (set-paused (paused-state bool))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (var-set paused paused-state)
    (ok paused-state)
  )
)
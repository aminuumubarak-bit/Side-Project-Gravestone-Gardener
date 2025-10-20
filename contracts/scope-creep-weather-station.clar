;; Scope Creep Weather Station
;; Forecasts when 'MVP' turns into 'rewrite the internet'
;; A smart contract that tracks project complexity and predicts scope creep

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-invalid-input (err u102))
(define-constant err-already-exists (err u103))
(define-constant err-insufficient-permission (err u104))

;; Scope creep severity levels
(define-constant scope-level-minimal u1)
(define-constant scope-level-moderate u2)
(define-constant scope-level-concerning u3)
(define-constant scope-level-critical u4)
(define-constant scope-level-catastrophic u5)

;; Warning thresholds
(define-constant feature-count-warning u10)
(define-constant complexity-score-warning u50)
(define-constant timeline-extension-warning u3)

;; Data Variables
(define-data-var next-project-id uint u1)
(define-data-var total-projects uint u0)
(define-data-var global-warning-count uint u0)

;; Data Maps
;; Project registry with comprehensive metadata
(define-map projects
  { project-id: uint }
  {
    owner: principal,
    name: (string-ascii 64),
    description: (string-ascii 256),
    initial-scope: (string-ascii 128),
    current-scope: (string-ascii 256),
    feature-count: uint,
    complexity-score: uint,
    initial-timeline: uint,
    current-timeline: uint,
    warning-level: uint,
    created-at: uint,
    last-updated: uint,
    is-active: bool
  }
)

;; Feature tracking for scope expansion monitoring
(define-map project-features
  { project-id: uint, feature-id: uint }
  {
    name: (string-ascii 64),
    description: (string-ascii 256),
    complexity: uint,
    added-at: uint,
    estimated-hours: uint,
    priority: uint,
    status: (string-ascii 16)
  }
)

;; Project warnings and alerts
(define-map project-warnings
  { project-id: uint, warning-id: uint }
  {
    warning-type: (string-ascii 32),
    severity: uint,
    message: (string-ascii 256),
    triggered-at: uint,
    acknowledged: bool
  }
)

;; Timeline prediction models
(define-map timeline-predictions
  { project-id: uint }
  {
    original-estimate: uint,
    current-estimate: uint,
    confidence-level: uint,
    prediction-factors: (list 10 uint),
    last-calculated: uint
  }
)

;; Project metrics for analysis
(define-map project-metrics
  { project-id: uint }
  {
    scope-expansion-ratio: uint,
    feature-velocity: uint,
    complexity-growth: uint,
    timeline-slippage: uint,
    risk-score: uint
  }
)

;; Private Functions

;; Calculate complexity score based on multiple factors
(define-private (calculate-complexity-score (feature-count uint) (avg-complexity uint))
  (+ (* feature-count u2) (* avg-complexity u3))
)

;; Determine warning level based on project metrics
(define-private (determine-warning-level (complexity uint) (timeline-ratio uint) (feature-count uint))
  (let (
    (complexity-factor (if (> complexity u80) u2 (if (> complexity u50) u1 u0)))
    (timeline-factor (if (> timeline-ratio u300) u2 (if (> timeline-ratio u200) u1 u0)))
    (feature-factor (if (> feature-count u15) u2 (if (> feature-count u10) u1 u0)))
    (total-score (+ complexity-factor timeline-factor feature-factor))
  )
    (if (>= total-score u5)
      scope-level-catastrophic
      (if (>= total-score u4)
        scope-level-critical
        (if (>= total-score u2)
          scope-level-concerning
          (if (>= total-score u1)
            scope-level-moderate
            scope-level-minimal
          )
        )
      )
    )
  )
)

;; Calculate timeline prediction based on historical data
(define-private (predict-timeline (initial-estimate uint) (current-features uint) (complexity-avg uint))
  (let (
    (complexity-multiplier (+ u100 (* complexity-avg u2)))
    (feature-multiplier (+ u100 (* current-features u5)))
    (base-prediction (/ (* initial-estimate complexity-multiplier) u100))
  )
    (/ (* base-prediction feature-multiplier) u100)
  )
)

;; Validate project input parameters
(define-private (validate-project-input (name (string-ascii 64)) (timeline uint))
  (and 
    (> (len name) u0)
    (< (len name) u65)
    (> timeline u0)
    (< timeline u365)
  )
)

;; Public Functions

;; Create a new project with baseline metrics
(define-public (create-project 
  (name (string-ascii 64))
  (description (string-ascii 256))
  (initial-scope (string-ascii 128))
  (initial-timeline uint)
)
  (let (
    (project-id (var-get next-project-id))
    (current-time u1000000)
  )
    (asserts! (validate-project-input name initial-timeline) err-invalid-input)
    
    (map-set projects
      { project-id: project-id }
      {
        owner: tx-sender,
        name: name,
        description: description,
        initial-scope: initial-scope,
        current-scope: initial-scope,
        feature-count: u0,
        complexity-score: u0,
        initial-timeline: initial-timeline,
        current-timeline: initial-timeline,
        warning-level: scope-level-minimal,
        created-at: current-time,
        last-updated: current-time,
        is-active: true
      }
    )
    
    (var-set next-project-id (+ project-id u1))
    (var-set total-projects (+ (var-get total-projects) u1))
    
    (ok project-id)
  )
)

;; Add new features and monitor scope expansion
(define-public (track-feature
  (project-id uint)
  (feature-name (string-ascii 64))
  (feature-description (string-ascii 256))
  (complexity uint)
  (estimated-hours uint)
  (priority uint)
)
  (let (
    (project (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
    (current-time u1000000)
    (new-feature-count (+ (get feature-count project) u1))
    (feature-id new-feature-count)
  )
    (asserts! (is-eq (get owner project) tx-sender) err-insufficient-permission)
    (asserts! (get is-active project) err-invalid-input)
    (asserts! (and (> complexity u0) (<= complexity u10)) err-invalid-input)
    
    ;; Add the feature
    (map-set project-features
      { project-id: project-id, feature-id: feature-id }
      {
        name: feature-name,
        description: feature-description,
        complexity: complexity,
        added-at: current-time,
        estimated-hours: estimated-hours,
        priority: priority,
        status: "planned"
      }
    )
    
    ;; Update project with new metrics
    (let (
      (new-complexity (calculate-complexity-score new-feature-count complexity))
      (new-timeline (predict-timeline (get initial-timeline project) new-feature-count complexity))
      (warning-level (determine-warning-level new-complexity 
                                            (/ (* new-timeline u100) (get initial-timeline project))
                                            new-feature-count))
    )
      (map-set projects
        { project-id: project-id }
        (merge project {
          feature-count: new-feature-count,
          complexity-score: new-complexity,
          current-timeline: new-timeline,
          warning-level: warning-level,
          last-updated: current-time
        })
      )
      
      ;; Check if warning should be issued
      (if (>= warning-level scope-level-concerning)
        (begin
          (try! (issue-warning project-id warning-level "Scope creep detected" current-time))
          true
        )
        true
      )
    )
    
    (ok feature-id)
  )
)

;; Issue warnings when scope creep reaches critical levels
(define-public (issue-warning
  (project-id uint)
  (severity uint)
  (message (string-ascii 256))
  (timestamp uint)
)
  (let (
    (project (unwrap! (map-get? projects { project-id: project-id }) err-not-found))
    (warning-id (+ (get feature-count project) u1))
  )
    (asserts! (is-eq (get owner project) tx-sender) err-insufficient-permission)
    
    (map-set project-warnings
      { project-id: project-id, warning-id: warning-id }
      {
        warning-type: "scope-creep",
        severity: severity,
        message: message,
        triggered-at: timestamp,
        acknowledged: false
      }
    )
    
    (var-set global-warning-count (+ (var-get global-warning-count) u1))
    (ok warning-id)
  )
)

;; Read-only functions

;; Get project details
(define-read-only (get-project (project-id uint))
  (map-get? projects { project-id: project-id })
)

;; Get project metrics
(define-read-only (get-project-metrics (project-id uint))
  (map-get? project-metrics { project-id: project-id })
)

;; Get project warnings
(define-read-only (get-project-warnings (project-id uint) (warning-id uint))
  (map-get? project-warnings { project-id: project-id, warning-id: warning-id })
)

;; Get timeline predictions
(define-read-only (get-timeline-prediction (project-id uint))
  (map-get? timeline-predictions { project-id: project-id })
)

;; Get global statistics
(define-read-only (get-global-stats)
  {
    total-projects: (var-get total-projects),
    total-warnings: (var-get global-warning-count),
    next-project-id: (var-get next-project-id)
  }
)

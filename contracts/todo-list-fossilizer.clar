;; Todo List Fossilizer
;; Preserves extinct tasks in amber-styled checkboxes
;; A digital archaeology system for abandoned project tasks

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u200))
(define-constant err-not-found (err u201))
(define-constant err-invalid-input (err u202))
(define-constant err-already-exists (err u203))
(define-constant err-insufficient-permission (err u204))
(define-constant err-task-already-fossilized (err u205))

;; Task status constants
(define-constant task-status-todo u1)
(define-constant task-status-in-progress u2)
(define-constant task-status-completed u3)
(define-constant task-status-abandoned u4)
(define-constant task-status-fossilized u5)

;; Priority levels
(define-constant priority-low u1)
(define-constant priority-medium u2)
(define-constant priority-high u3)
(define-constant priority-critical u4)

;; Fossil quality ratings
(define-constant fossil-quality-poor u1)
(define-constant fossil-quality-good u2)
(define-constant fossil-quality-excellent u3)
(define-constant fossil-quality-legendary u4)

;; Data Variables
(define-data-var next-task-id uint u1)
(define-data-var next-fossil-id uint u1)
(define-data-var total-tasks uint u0)
(define-data-var total-fossils uint u0)
(define-data-var fossilization-count uint u0)

;; Data Maps
;; Task preservation system with comprehensive metadata
(define-map tasks
  { task-id: uint }
  {
    owner: principal,
    project-name: (string-ascii 64),
    title: (string-ascii 128),
    description: (string-ascii 512),
    priority: uint,
    status: uint,
    created-at: uint,
    updated-at: uint,
    due-date: (optional uint),
    estimated-hours: uint,
    actual-hours: uint,
    tags: (list 5 (string-ascii 32)),
    dependencies: (list 10 uint),
    is-fossilized: bool
  }
)

;; Fossilized tasks - permanent preservation in amber
(define-map fossils
  { fossil-id: uint }
  {
    original-task-id: uint,
    owner: principal,
    project-name: (string-ascii 64),
    task-title: (string-ascii 128),
    fossilization-reason: (string-ascii 256),
    fossil-quality: uint,
    preservation-date: uint,
    amber-coating: (string-ascii 64),
    archaeological-notes: (string-ascii 512),
    rarity-score: uint,
    discovery-bonus: uint
  }
)

;; Historical task analysis patterns
(define-map task-patterns
  { owner: principal, pattern-id: uint }
  {
    pattern-type: (string-ascii 32),
    frequency: uint,
    completion-rate: uint,
    average-duration: uint,
    common-failures: (list 5 (string-ascii 64)),
    insights: (string-ascii 256),
    confidence-level: uint
  }
)

;; Legacy project registry for restoration
(define-map legacy-projects
  { project-id: uint }
  {
    owner: principal,
    name: (string-ascii 64),
    description: (string-ascii 256),
    task-count: uint,
    completion-percentage: uint,
    abandonment-date: uint,
    restoration-attempts: uint,
    fossil-count: uint,
    archaeological-value: uint
  }
)

;; Insight generation from fossilized data
(define-map developer-insights
  { developer: principal }
  {
    total-tasks: uint,
    completion-rate: uint,
    average-task-duration: uint,
    most-common-failure: (string-ascii 64),
    productivity-score: uint,
    procrastination-index: uint,
    archaeological-discoveries: uint,
    wisdom-level: uint
  }
)

;; Task categories and classification
(define-map task-categories
  { category-id: uint }
  {
    name: (string-ascii 32),
    description: (string-ascii 128),
    fossilization-rate: uint,
    survival-probability: uint,
    extinction-factors: (list 5 (string-ascii 64))
  }
)

;; Private Functions

;; Calculate fossil quality based on task characteristics
(define-private (calculate-fossil-quality (task-age uint) (complexity uint) (abandonment-reason (string-ascii 256)))
  (let (
    (age-factor (if (> task-age u86400) u2 u1))  ;; More than a day old
    (complexity-factor (if (> complexity u5) u2 u1))
    (reason-factor (if (> (len abandonment-reason) u50) u1 u0))
    (total-quality (+ age-factor complexity-factor reason-factor))
  )
    (if (>= total-quality u4)
      fossil-quality-legendary
      (if (>= total-quality u3)
        fossil-quality-excellent
        (if (>= total-quality u2)
          fossil-quality-good
          fossil-quality-poor
        )
      )
    )
  )
)

;; Determine rarity score for archaeological value
(define-private (determine-rarity-score (priority uint) (age uint) (complexity uint))
  (let (
    (priority-multiplier (+ u1 priority))
    (age-bonus (/ age u86400))  ;; Days old
    (complexity-bonus (* complexity u2))
  )
    (+ (* priority-multiplier u10) age-bonus complexity-bonus)
  )
)

;; Validate task input parameters
(define-private (validate-task-input (title (string-ascii 128)) (priority uint))
  (and 
    (> (len title) u0)
    (< (len title) u129)
    (>= priority priority-low)
    (<= priority priority-critical)
  )
)

;; Calculate completion patterns for insights
(define-private (analyze-completion-pattern (completed-tasks uint) (total-task-count uint))
  (if (> total-task-count u0)
    (/ (* completed-tasks u100) total-task-count)
    u0
  )
)

;; Public Functions

;; Preserve a task permanently in the blockchain
(define-public (preserve-task
  (project-name (string-ascii 64))
  (title (string-ascii 128))
  (description (string-ascii 512))
  (priority uint)
  (estimated-hours uint)
  (tags (list 5 (string-ascii 32)))
)
  (let (
    (task-id (var-get next-task-id))
    (current-time u1000000)
  )
    (asserts! (validate-task-input title priority) err-invalid-input)
    
    (map-set tasks
      { task-id: task-id }
      {
        owner: tx-sender,
        project-name: project-name,
        title: title,
        description: description,
        priority: priority,
        status: task-status-todo,
        created-at: current-time,
        updated-at: current-time,
        due-date: none,
        estimated-hours: estimated-hours,
        actual-hours: u0,
        tags: tags,
        dependencies: (list),
        is-fossilized: false
      }
    )
    
    (var-set next-task-id (+ task-id u1))
    (var-set total-tasks (+ (var-get total-tasks) u1))
    
    (ok task-id)
  )
)

;; Transform completed/abandoned tasks into blockchain fossils
(define-public (create-fossil
  (task-id uint)
  (fossilization-reason (string-ascii 256))
  (archaeological-notes (string-ascii 512))
)
  (let (
    (task (unwrap! (map-get? tasks { task-id: task-id }) err-not-found))
    (current-time u1000000)
    (fossil-id (var-get next-fossil-id))
    (task-age (- current-time (get created-at task)))
    (fossil-quality (calculate-fossil-quality task-age (get priority task) fossilization-reason))
    (rarity-score (determine-rarity-score (get priority task) task-age (get estimated-hours task)))
  )
    (asserts! (is-eq (get owner task) tx-sender) err-insufficient-permission)
    (asserts! (not (get is-fossilized task)) err-task-already-fossilized)
    
    ;; Create the fossil
    (map-set fossils
      { fossil-id: fossil-id }
      {
        original-task-id: task-id,
        owner: tx-sender,
        project-name: (get project-name task),
        task-title: (get title task),
        fossilization-reason: fossilization-reason,
        fossil-quality: fossil-quality,
        preservation-date: current-time,
        amber-coating: "crystallized-procrastination",
        archaeological-notes: archaeological-notes,
        rarity-score: rarity-score,
        discovery-bonus: (* fossil-quality u10)
      }
    )
    
    ;; Mark original task as fossilized
    (map-set tasks
      { task-id: task-id }
      (merge task {
        status: task-status-fossilized,
        is-fossilized: true,
        updated-at: current-time
      })
    )
    
    (var-set next-fossil-id (+ fossil-id u1))
    (var-set total-fossils (+ (var-get total-fossils) u1))
    (var-set fossilization-count (+ (var-get fossilization-count) u1))
    
    (ok fossil-id)
  )
)

;; Study historical completion patterns for insights
(define-public (analyze-patterns (developer principal))
  (let (
    (current-time u1000000)
    (pattern-id u1)  ;; Simplified for this implementation
  )
    ;; This would normally analyze all tasks from the developer
    ;; For brevity, we'll create a basic pattern entry
    (map-set task-patterns
      { owner: developer, pattern-id: pattern-id }
      {
        pattern-type: "basic-analysis",
        frequency: u5,
        completion-rate: u65,  ;; Example 65% completion rate
        average-duration: u120,  ;; 2 hours average
        common-failures: (list "scope-creep" "perfectionism" "distraction" "complexity" "burnout"),
        insights: "Tends to abandon tasks when complexity exceeds initial estimates",
        confidence-level: u75
      }
    )
    
    (ok pattern-id)
  )
)

;; Generate insights from fossilized task data
(define-public (generate-insights (developer principal))
  (let (
    (current-time u1000000)
  )
    (map-set developer-insights
      { developer: developer }
      {
        total-tasks: u25,  ;; Example metrics
        completion-rate: u68,
        average-task-duration: u180,  ;; 3 hours
        most-common-failure: "feature-creep",
        productivity-score: u75,
        procrastination-index: u45,
        archaeological-discoveries: u3,
        wisdom-level: u2
      }
    )
    
    (ok true)
  )
)

;; Read-only functions

;; Get task details
(define-read-only (get-task (task-id uint))
  (map-get? tasks { task-id: task-id })
)

;; Get fossil details
(define-read-only (get-fossil (fossil-id uint))
  (map-get? fossils { fossil-id: fossil-id })
)

;; Get task patterns for analysis
(define-read-only (get-task-patterns (owner principal) (pattern-id uint))
  (map-get? task-patterns { owner: owner, pattern-id: pattern-id })
)

;; Get developer insights
(define-read-only (get-developer-insights (developer principal))
  (map-get? developer-insights { developer: developer })
)

;; Get global fossilization statistics
(define-read-only (get-fossil-stats)
  {
    total-tasks: (var-get total-tasks),
    total-fossils: (var-get total-fossils),
    fossilization-rate: (if (> (var-get total-tasks) u0) 
                          (/ (* (var-get total-fossils) u100) (var-get total-tasks))
                          u0),
    next-task-id: (var-get next-task-id),
    next-fossil-id: (var-get next-fossil-id)
  }
)

;; Check if a task is eligible for fossilization
(define-read-only (is-fossilizable (task-id uint))
  (match (map-get? tasks { task-id: task-id })
    task-data (and 
                (not (get is-fossilized task-data))
                (or 
                  (is-eq (get status task-data) task-status-abandoned)
                  (is-eq (get status task-data) task-status-completed)
                )
              )
    false
  )
)

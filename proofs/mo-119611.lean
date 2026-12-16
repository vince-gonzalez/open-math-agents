import OMAStatements.S_mo_119611

set_option maxHeartbeats 4000000 in
theorem OMA.solution : type_of% @OMA.S_mo_119611.main := by
  intro n hn hle
  interval_cases n <;> decide +kernel

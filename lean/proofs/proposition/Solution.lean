-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.FiniteGroups.NormalSubgroupOrders.NilpotentOrders

open D5.S3.FiniteGroups.NormalSubgroupOrders

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn hexists
  obtain ⟨H, hHorder, hnon⟩ := hexists
  have hAntecedent : DasAntecedent n :=
    ⟨⟨H.carrier, H.group, H.finite⟩, hHorder, hnon⟩
  obtain ⟨G, hGorder, hnoncyclic, hD⟩ := das_problem_7_1_sufficiency n hn hAntecedent
  exact ⟨⟨G.Carrier, G.group, G.finite⟩, hGorder, hnoncyclic, hD⟩

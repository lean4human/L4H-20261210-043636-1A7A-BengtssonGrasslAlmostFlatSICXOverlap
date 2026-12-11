-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Magic.BengtssonGrasslAlmostFlatSIC

open D5.S3.Quantum.Magic

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro d _ hd v hv hsic j hj
  have hansatz : BengtssonGrasslAlmostFlatSIC.IsAlmostFlat d v := hv
  have hfiducial :
      ErewGoldsteinSICStabilizerRefutation.IsSICFiducial d
        (almostFlatSICNormalize d v) := by
    refine ⟨hsic.1, ?_⟩
    intro a b hab
    rw [BengtssonGrasslAlmostFlatSIC.displacement_overlap_sum]
    exact hsic.2 a b hab
  have h := BengtssonGrasslAlmostFlatSIC.result d hd v hansatz hfiducial j hj
  rw [BengtssonGrasslAlmostFlatSIC.overlap_sum] at h
  exact h

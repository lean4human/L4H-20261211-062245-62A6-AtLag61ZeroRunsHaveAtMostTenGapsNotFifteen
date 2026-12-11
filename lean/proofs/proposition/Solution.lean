import Target

-- Two bits encode each of the residues 0, 1, 2. Each word has 128 residues.
private def words : Array Nat := ([
  33084800236996839366223773467244730181706472826300543642649244911857695719424,
  67460245146938953133491478493615579579888543602482763350336739905175837811858,
  29211566603273789957262142050945400966428252980989301554462546496680507888788,
  37379420508170947210011067837859642789154423604058510071478218651556742056522,
  16545922556215891230093041648208243192088376044046006778937258968438956794889,
  37202981233330644842247483594882500389758143443831496412809338446361718858788,
  16799430358640309740610460760748362625679475805790216996349597129319813104194,
  38285178523176774915537815734573260516061416292562630853248274492183893021353,
  33602343211203244361043247941648737873695264003094251007640671499512374792850,
  16801205104969486253856423649196156019354378866805102626240692144604749908554,
  18617551602862605724028105282432185489288637846288547341363506145012975215909,
  16867316937218829008256066822510623826478804510050668609999585301317131258153,
  33725833138481381127118087671733954956343588683894315584250538172764731803941,
  76506501104480677214891700056145900099565343557646568339538958551604668285506,
  33148332397695953995135004638423199457367928838051995793661285218944107565650,
  33602410210044184073714012552511980907311964989614767085875348598710833072457,
  74195779156852190454907720846267329787960811145393270286084214229492862372426,
  65388506759675507858749579719261972247868831730514416687638202750935355250002,
  16801198189690304518188406165644937199333886593627348781448817226698070332050,
  18617551603011279742781929784696990532728159648210686199484851789151067067685,
  74470206411450415073637523300506104319795316825123098758337196278349150102821,
  74470206411450415880255946820533533729428217796639703885292633964144411092132,
  67469267748875316032982494816382357484298027294963226769475627417622802670756,
  74470206394172592203885604339155266919666230207212105092862086163033106982036,
  37235103205725193017660267732286732249961327384823633887186950605799776670884,
  66336289133031389364885850236553326403507636717667641514823628856795016086082,
  4071813494231328988442666690867472166486602629502302914024780124005731554448,
  4202698158005548462864199032485579968791844732207432617708836504097658129065,
  16864839311216479613307232436896971085315926055157422220773515438180732052772,
  76441127780557240013793734809052576825479182133161771921309465641362897670800,
  16347126707392489840665869641122392746631342370387522741212659306922115109460,
  37234977742750442409524658105612797501411609524639083562424847943964583679268,
  16885157007766255990950958515840432778224534011288617054356856051611141974274,
  66183015087109404798728863644280104242227209557372609681078832427418534585380,
  18548944792879431246545250160912590316042804994969089407928829314347010534034,
  65198938823799336925560502656408406375185744364840751147065365646563274282277,
  66296645005922098888881487076323878202043282078265964373956497238939141313170,
  65388473922250007683615923765034173594413347142728156569449925859578335105682,
  38510451677686911381024096441600897653869482816400979795899174089422051250320,
  33148332456358748668492099883971104646813806687335944767983688365445961912978,
  74195779156848342240814589943973354388306225895569189934837547763676410890569,
  37348622698522529906521646931036717993802739254514367276226890154003848795474,
  1054207308566128363439182966302663604700801259738035768924470150089476821586,
  67467304605920545096869171675609099870622924548336349333869867588489647903913,
  74480128470038441210911266539621935724013821054437156883797563603561558398096,
  29211574182507350448019321556071945438487992983007634485348209868423790109844,
  18617516989779619666608678705541134948699292521926199390687106877882662688042,
  76456835393476409402095339313446868339663061419379829673131575442667928175189,
  66296629663061151821392190913657846706585813084326116631075183312656670167186,
  4221254003740783027482946910199555027024357841523920661464602560840305101376,
  33034996044468834691168553968449494528167946366058691157757779209648464995364,
  66293095965549965420942608468490675678457987124294458178982670841671961584789,
  16347118494726970296486760429922515161960577422363574240676487711817494336146,
  29012764714785512349190646779182538826435045862292778761296976681740966044708,
  65388485569430129388239073964893772456594543202256739606286807577146296013394,
  16799434945795450642385331963067908622782291411148253572920194092605567552144,
  33725834106132383848220869353428728765608597346415577523431254155261899876645,
  67204821012785107663275901660796625755906378299445529124723658997147342817609,
  67469267748876035905623329686056169631917390757602337719561559204970882176148,
  74180332631622011866230861748499269782089099669600684183373288425758309034560,
  16347121457786200712581773777888008440991138686939810169296764976389930919076,
  74443071454884180137977552174427293185212107019341447857200717795297776116772,
  16546814421333899873129835900451611474368096434054003613008553671960489508900,
  4086779620171642601051720841844617492282368029135335073737569131320132838693,
  18610767863728453132447712172397941126018412774457939862524733150336312297737,
  4086779626911635821576704825669982192820930177283686544323307660119324043561,
  16185601364115873324478498585724450483536468601699154042184654838903902217,
  33761923155086377189545730883772232399895764775622650608688168476656345352457,
  33600700525688361860635247293049638121821312709690013556361528172598031172162,
  4134486473450058170374384014092450221912453047277328783670557935757714334722,
  33761939197972650544732665297941686672133467410403052598290588008974731774217,
  67197725440607907188300952027675597202092660401001079693826129825930972572226,
  74470206563589621236590773968381736261307719057764725385398904830706109949076,
  67469267748876005560558112691315498007075245898799166795952483666501033043108,
  37390474887174008837591709692931880205918841623133673751879820151124397468224,
  16347118507508294688808796715382925273785399009739177552618652210197840433746,
  155225170980
] : List Nat).toArray

private def digit (n : Nat) : Nat :=
  (words[n / 128]! >>> (2 * (n % 128))) % 4

private def pattern (r g : Nat) : Bool :=
  (List.range (4 * g + 1)).all fun i => (digit (r + i) == 0) == (i % 4 == 0)

private def recCheck (n : Nat) : Prop :=
  if n < 61 then digit n = 0
  else if n = 61 then digit n = 1
  else digit n = (digit (n - 1) + digit (n - 61) ^ 2) % 3

private instance (n : Nat) : Decidable (recCheck n) := by unfold recCheck; infer_instance

private theorem step_rule (n : ℕ) (hn : 61 < n) :
    finchSeq 61 n = finchSeq 61 (n - 1) + (finchSeq 61 (n - 61)) ^ 2 := by
  rw [finchSeq]
  simp only [ite_eq_right (show ¬n < 61 by omega), ite_eq_right (show n ≠ 61 by omega),
    dite_eq_left (by decide : 0 < 61)]

private theorem value_certificate
    (hrec : ∀ n : ℕ, n ≤ 9746 → recCheck n) (n : ℕ) (hn : n ≤ 9746) :
    (digit n : ZMod 3) = finchSeq 61 n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have h := hrec n hn
    by_cases hlt : n < 61
    · rw [show digit n = 0 by simpa only [recCheck, ite_eq_left hlt] using h, finchSeq]
      simp only [Nat.cast_zero, ite_eq_left hlt]
    by_cases heq : n = 61
    · rw [show digit n = 1 by simpa only [recCheck, ite_eq_right hlt, ite_eq_left heq] using h,
        finchSeq]
      simp only [Nat.cast_one, ite_eq_right hlt, ite_eq_left heq]
    have hv : digit n = (digit (n - 1) + digit (n - 61) ^ 2) % 3 := by
      simpa only [recCheck, ite_eq_right hlt, ite_eq_right heq] using h
    rw [hv, ZMod.natCast_mod, Nat.cast_add, Nat.cast_pow, ih (n - 1) (by omega) (by omega),
      ih (n - 61) (by omega) (by omega), step_rule n (by omega)]

private theorem propagate_period
    (hbase : ∀ n : ℕ, 740 ≤ n → n < 801 → finchSeq 61 (n + 8946) = finchSeq 61 n)
    (n : ℕ) (hn : 740 ≤ n) : finchSeq 61 (n + 8946) = finchSeq 61 n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h : n < 801
    · exact hbase n hn h
    have h₁ : n + 8946 - 1 = n - 1 + 8946 := by omega
    have h₂ : n + 8946 - 61 = n - 61 + 8946 := by omega
    rw [step_rule (n + 8946) (by omega), step_rule n (by omega), h₁, h₂,
      ih (n - 1) (by omega) (by omega), ih (n - 61) (by omega) (by omega)]

private theorem multiply_period
    (hper : ∀ n : ℕ, 740 ≤ n → finchSeq 61 (n + 8946) = finchSeq 61 n)
    (n m : ℕ) (hn : 740 ≤ n) :
    finchSeq 61 (n + 8946 * m) = finchSeq 61 n := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, hper (n + 8946 * m) (by omega), ih]

private theorem reduced_run
    (hper : ∀ n : ℕ, 740 ≤ n → finchSeq 61 (n + 8946) = finchSeq 61 n)
    {r m g : ℕ} (hr : 740 ≤ r) :
    IsRun 61 (r + 8946 * m) g ↔ IsRun 61 r g := by
  have hb (i : ℕ) :
      finchSeq 61 (r + 8946 * m + i) = finchSeq 61 (r + i) := by
    rw [Nat.add_right_comm]
    exact multiply_period hper (r + i) m (by omega)
  unfold IsRun
  constructor
  · rintro ⟨_, hg, h⟩
    exact ⟨by omega, hg, fun i hi => by simpa only [hb] using h i hi⟩
  · rintro ⟨_, hg, h⟩
    exact ⟨by omega, hg, fun i hi => by simpa only [hb] using h i hi⟩

private theorem reduce_index {r : ℕ} (hr : 740 ≤ r) :
    ∃ j m : ℕ, 740 ≤ j ∧ j < 9686 ∧ r = j + 8946 * m := by
  refine ⟨740 + (r - 740) % 8946, (r - 740) / 8946, by omega, by omega, ?_⟩
  omega

private def localCheck (n : ℕ) : Prop :=
  n ≤ 9746 →
  digit n < 3 ∧ recCheck n ∧
  (740 ≤ n ∧ n < 801 → digit (n + 8946) = digit n) ∧
  (62 ≤ n ∧ n < 9686 →
    (pattern n 10 = true ↔ n = 2780) ∧ pattern n 11 = false)

private instance (n : ℕ) : Decidable (localCheck n) := by unfold localCheck; infer_instance


-- Each declaration checks one block with a kernel-evaluated finite decision.
private theorem checkBlock0 :
    ∀ a b : Fin 16, localCheck (0 + 16 * a.val + b.val) := by decide

private theorem checkBlock1 :
    ∀ a b : Fin 16, localCheck (256 + 16 * a.val + b.val) := by decide

private theorem checkBlock2 :
    ∀ a b : Fin 16, localCheck (512 + 16 * a.val + b.val) := by decide

private theorem checkBlock3 :
    ∀ a b : Fin 16, localCheck (768 + 16 * a.val + b.val) := by decide

private theorem checkBlock4 :
    ∀ a b : Fin 16, localCheck (1024 + 16 * a.val + b.val) := by decide

private theorem checkBlock5 :
    ∀ a b : Fin 16, localCheck (1280 + 16 * a.val + b.val) := by decide

private theorem checkBlock6 :
    ∀ a b : Fin 16, localCheck (1536 + 16 * a.val + b.val) := by decide

private theorem checkBlock7 :
    ∀ a b : Fin 16, localCheck (1792 + 16 * a.val + b.val) := by decide

private theorem checkBlock8 :
    ∀ a b : Fin 16, localCheck (2048 + 16 * a.val + b.val) := by decide

private theorem checkBlock9 :
    ∀ a b : Fin 16, localCheck (2304 + 16 * a.val + b.val) := by decide

private theorem checkBlock10 :
    ∀ a b : Fin 16, localCheck (2560 + 16 * a.val + b.val) := by decide

private theorem checkBlock11 :
    ∀ a b : Fin 16, localCheck (2816 + 16 * a.val + b.val) := by decide

private theorem checkBlock12 :
    ∀ a b : Fin 16, localCheck (3072 + 16 * a.val + b.val) := by decide

private theorem checkBlock13 :
    ∀ a b : Fin 16, localCheck (3328 + 16 * a.val + b.val) := by decide

private theorem checkBlock14 :
    ∀ a b : Fin 16, localCheck (3584 + 16 * a.val + b.val) := by decide

private theorem checkBlock15 :
    ∀ a b : Fin 16, localCheck (3840 + 16 * a.val + b.val) := by decide

private theorem checkBlock16 :
    ∀ a b : Fin 16, localCheck (4096 + 16 * a.val + b.val) := by decide

private theorem checkBlock17 :
    ∀ a b : Fin 16, localCheck (4352 + 16 * a.val + b.val) := by decide

private theorem checkBlock18 :
    ∀ a b : Fin 16, localCheck (4608 + 16 * a.val + b.val) := by decide

private theorem checkBlock19 :
    ∀ a b : Fin 16, localCheck (4864 + 16 * a.val + b.val) := by decide

private theorem checkBlock20 :
    ∀ a b : Fin 16, localCheck (5120 + 16 * a.val + b.val) := by decide

private theorem checkBlock21 :
    ∀ a b : Fin 16, localCheck (5376 + 16 * a.val + b.val) := by decide

private theorem checkBlock22 :
    ∀ a b : Fin 16, localCheck (5632 + 16 * a.val + b.val) := by decide

private theorem checkBlock23 :
    ∀ a b : Fin 16, localCheck (5888 + 16 * a.val + b.val) := by decide

private theorem checkBlock24 :
    ∀ a b : Fin 16, localCheck (6144 + 16 * a.val + b.val) := by decide

private theorem checkBlock25 :
    ∀ a b : Fin 16, localCheck (6400 + 16 * a.val + b.val) := by decide

private theorem checkBlock26 :
    ∀ a b : Fin 16, localCheck (6656 + 16 * a.val + b.val) := by decide

private theorem checkBlock27 :
    ∀ a b : Fin 16, localCheck (6912 + 16 * a.val + b.val) := by decide

private theorem checkBlock28 :
    ∀ a b : Fin 16, localCheck (7168 + 16 * a.val + b.val) := by decide

private theorem checkBlock29 :
    ∀ a b : Fin 16, localCheck (7424 + 16 * a.val + b.val) := by decide

private theorem checkBlock30 :
    ∀ a b : Fin 16, localCheck (7680 + 16 * a.val + b.val) := by decide

private theorem checkBlock31 :
    ∀ a b : Fin 16, localCheck (7936 + 16 * a.val + b.val) := by decide

private theorem checkBlock32 :
    ∀ a b : Fin 16, localCheck (8192 + 16 * a.val + b.val) := by decide

private theorem checkBlock33 :
    ∀ a b : Fin 16, localCheck (8448 + 16 * a.val + b.val) := by decide

private theorem checkBlock34 :
    ∀ a b : Fin 16, localCheck (8704 + 16 * a.val + b.val) := by decide

private theorem checkBlock35 :
    ∀ a b : Fin 16, localCheck (8960 + 16 * a.val + b.val) := by decide

private theorem checkBlock36 :
    ∀ a b : Fin 16, localCheck (9216 + 16 * a.val + b.val) := by decide

private theorem checkBlock37 :
    ∀ a b : Fin 16, localCheck (9472 + 16 * a.val + b.val) := by decide

private theorem checkBlock38 :
    ∀ a b : Fin 16, localCheck (9728 + 16 * a.val + b.val) := by decide

private theorem check_all (n : ℕ) (hn : n ≤ 9746) : localCheck n := by
  let a : Fin 16 := ⟨n % 256 / 16, by omega⟩
  let b : Fin 16 := ⟨n % 16, by omega⟩
  have hindex : n = 256 * (n / 256) + 16 * a.val + b.val := by
    dsimp [a, b]
    omega
  nth_rw 1 [hindex]
  generalize hc : n / 256 = c at *
  have hbound : c ≤ 38 := by omega
  interval_cases c
  · exact checkBlock0 a b
  · exact checkBlock1 a b
  · exact checkBlock2 a b
  · exact checkBlock3 a b
  · exact checkBlock4 a b
  · exact checkBlock5 a b
  · exact checkBlock6 a b
  · exact checkBlock7 a b
  · exact checkBlock8 a b
  · exact checkBlock9 a b
  · exact checkBlock10 a b
  · exact checkBlock11 a b
  · exact checkBlock12 a b
  · exact checkBlock13 a b
  · exact checkBlock14 a b
  · exact checkBlock15 a b
  · exact checkBlock16 a b
  · exact checkBlock17 a b
  · exact checkBlock18 a b
  · exact checkBlock19 a b
  · exact checkBlock20 a b
  · exact checkBlock21 a b
  · exact checkBlock22 a b
  · exact checkBlock23 a b
  · exact checkBlock24 a b
  · exact checkBlock25 a b
  · exact checkBlock26 a b
  · exact checkBlock27 a b
  · exact checkBlock28 a b
  · exact checkBlock29 a b
  · exact checkBlock30 a b
  · exact checkBlock31 a b
  · exact checkBlock32 a b
  · exact checkBlock33 a b
  · exact checkBlock34 a b
  · exact checkBlock35 a b
  · exact checkBlock36 a b
  · exact checkBlock37 a b
  · exact checkBlock38 a b

private theorem certified_pattern (cert : ∀ n : ℕ, n ≤ 9746 → localCheck n)
    {r g : ℕ} (hr : 62 ≤ r) (hg : 1 ≤ g) (hbound : r + 4 * g ≤ 9746) :
    IsRun 61 r g ↔ pattern r g = true := by
  have hrec (n : ℕ) (hn : n ≤ 9746) := (cert n hn hn).2.1
  have hzero (i : ℕ) (hi : i ≤ 4 * g) : finchSeq 61 (r + i) = 0 ↔ digit (r + i) = 0 := by
    have hb : r + i ≤ 9746 := by omega
    rw [← value_certificate hrec (r + i) hb]
    constructor
    · intro h
      have hval := congrArg ZMod.val h
      rwa [ZMod.val_natCast_of_lt (cert (r + i) hb hb).1, ZMod.val_zero] at hval
    · intro h
      rw [h, Nat.cast_zero]
  simp only [IsRun, hr, hg, true_and, pattern, List.all_eq_true, List.mem_range]
  constructor
  · intro h i hi
    have hii : i ≤ 4 * g := by omega
    have h' := (h i hii)
    simp only [hzero i hii] at h'
    rw [beq_iff_eq]
    exact Bool.eq_iff_iff.mpr (by simpa only [beq_iff_eq] using h')
  · intro h i hi
    rw [hzero i hi]
    have he := h i (by omega)
    rw [beq_iff_eq] at he
    simpa only [beq_iff_eq] using Bool.eq_iff_iff.mp he

private theorem bounded_run_ten (cert : ∀ n : ℕ, n ≤ 9746 → localCheck n)
    {r : ℕ} (hr : 62 ≤ r) (hmax : r < 9686) : IsRun 61 r 10 ↔ r = 2780 := by
  have hb : r ≤ 9746 := by omega
  exact (certified_pattern cert hr (by decide) (by omega)).trans
    ((cert r hb hb).2.2.2 ⟨hr, hmax⟩).1

private theorem bounded_no_eleven (cert : ∀ n : ℕ, n ≤ 9746 → localCheck n)
    {r : ℕ} (hr : 62 ≤ r) (hmax : r < 9686) : ¬IsRun 61 r 11 := by
  have hb : r ≤ 9746 := by omega
  rw [certified_pattern cert hr (by decide) (by omega),
    ((cert r hb hb).2.2.2 ⟨hr, hmax⟩).2]
  decide

private theorem finish (cert : ∀ n : ℕ, n ≤ 9746 → localCheck n)
    (hmiss : digit (739 + 8946) ≠ digit 739) : wishpool_target_prop := by
  have hrec (n : ℕ) (hn : n ≤ 9746) := (cert n hn hn).2.1
  have hper : ∀ n : ℕ, 740 ≤ n → finchSeq 61 (n + 8946) = finchSeq 61 n := by
    apply propagate_period
    intro n hn hi
    have hb : n ≤ 9746 := by omega
    rw [← value_certificate hrec _ (by omega), ← value_certificate hrec n hb,
      (cert n hb hb).2.2.1 ⟨hn, hi⟩]
  have hmiss' : finchSeq 61 (739 + 8946) ≠ finchSeq 61 739 := by
    intro h
    rw [← value_certificate hrec _ (by decide), ← value_certificate hrec _ (by decide)] at h
    apply hmiss
    have ha := (cert (739 + 8946) (by decide) (by decide)).1
    have hb := (cert 739 (by decide) (by decide)).1
    simpa only [ZMod.val_natCast_of_lt ha, ZMod.val_natCast_of_lt hb] using
      congrArg ZMod.val h
  have hh : ∀ r : ℕ, IsRun 61 r 10 ↔ ∃ m : ℕ, r = 2780 + 8946 * m := by
    intro r
    constructor
    · intro h
      by_cases hs : r < 740
      · have he : r = 2780 := (bounded_run_ten cert h.1 (by omega)).mp h
        exact ⟨0, by simpa using he⟩
      · obtain ⟨j, m, hj, hjmax, rfl⟩ := reduce_index (by omega : 740 ≤ r)
        have he := (bounded_run_ten cert (r := j) (by omega) hjmax).mp
          ((reduced_run hper hj).mp h)
        exact ⟨m, by rw [he]⟩
    · rintro ⟨m, rfl⟩
      apply (reduced_run hper (r := 2780) (by decide)).mpr
      exact (bounded_run_ten cert (by decide) (by decide)).mpr rfl
  have hnoleven : ∀ r : ℕ, ¬IsRun 61 r 11 := by
    intro r h
    by_cases hs : r < 740
    · exact bounded_no_eleven cert h.1 (by omega) h
    · obtain ⟨j, m, hj, hjmax, rfl⟩ := reduce_index (by omega : 740 ≤ r)
      exact bounded_no_eleven cert (by omega) hjmax ((reduced_run hper hj).mp h)
  have hmax : ∀ r g : ℕ, IsRun 61 r g → g ≤ 10 := by
    intro r g h
    by_contra hg
    exact hnoleven r ⟨h.1, by decide, fun i hi => h.2.2 i (by omega)⟩
  refine ⟨⟨⟨2780, (hh _).mpr ⟨0, rfl⟩⟩, ?_⟩, ?_,
    ⟨⟨by decide, 739, fun n hn => hper n (by omega)⟩, ?_⟩,
    ⟨fun n hn => hper n (by omega), ?_⟩, hh⟩
  · rintro g ⟨r, h⟩
    exact hmax r g h
  · rintro ⟨r, h⟩
    have := hmax r 15 h
    omega
  · rintro q ⟨hq, μ, hqper⟩
    let r : ℕ := 2780 + 8946 * (μ + 1)
    have hr : μ < r := by dsimp [r]; omega
    have hrun := (hh r).mpr ⟨μ + 1, rfl⟩
    have hrun' : IsRun 61 (r + q) 10 := by
      have hstart : 62 ≤ r := hrun.1
      change (62 ≤ r + q) ∧ 1 ≤ 10 ∧
        ∀ i : ℕ, i ≤ 4 * 10 → (finchSeq 61 (r + q + i) = 0 ↔ i % 4 = 0)
      refine ⟨Nat.le_trans hstart (Nat.le_add_right r q), by decide, ?_⟩
      intro i hi
      have harg : r + q + i = r + i + q := Nat.add_right_comm r q i
      have htail : μ < r + i := lt_of_lt_of_le hr (Nat.le_add_right r i)
      have heq := hqper (r + i) htail
      simpa only [harg, heq] using hrun.2.2 i hi
    obtain ⟨m, hm⟩ := (hh _).mp hrun'
    dsimp [r] at hm
    omega
  · intro μ hμ
    by_contra hlt
    exact hmiss' (hμ 739 (by omega))

theorem wishpool_solution : wishpool_target_prop :=
  finish check_all (by decide)

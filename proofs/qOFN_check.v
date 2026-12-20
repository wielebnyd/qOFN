(* Maszynowa weryfikacja twierdzen z repozytorium wielebnyd/qOFN.
   Coq 8.18 + Coquelicot. Kompilacja: coqc qOFN_check.v *)

From Coq Require Import Reals Lra Lia Arith FunctionalExtensionality.
From Coquelicot Require Import Coquelicot.
Open Scope R_scope.

(* ---------- Definicje 1-4 ---------- *)

(* Galezie jako funkcje R -> R. Ciaglosc nie jest potrzebna w Tw. 1 i 2. *)
Definition OFN := ((R -> R) * (R -> R))%type.
(* Wektor K-wymiarowy: wartosci na indeksach k < K. *)
Definition Step := ((nat -> R) * (nat -> R))%type.

Definition lift2 (op : R -> R -> R) (A B : OFN) : OFN :=
  (fun a => op (fst A a) (fst B a), fun a => op (snd A a) (snd B a)).
Definition slift2 (op : R -> R -> R) (A B : Step) : Step :=
  (fun k => op (fst A k) (fst B k), fun k => op (snd A k) (snd B k)).
Definition lift1 (phi : R -> R) (A : OFN) : OFN :=
  (fun a => phi (fst A a), fun a => phi (snd A a)).
Definition slift1 (phi : R -> R) (A : Step) : Step :=
  (fun k => phi (fst A k), fun k => phi (snd A k)).

Definition Pi (grid : nat -> R) (A : OFN) : Step :=
  (fun k => fst A (grid k), fun k => snd A (grid k)).

Definition sconst (c : R) : Step := (fun _ => c, fun _ => c).
Definition oconst (c : R) : OFN := (fun _ => c, fun _ => c).

(* ---------- Twierdzenie 1 ---------- *)

(* Dla KAZDEGO dzialania punktowego, w tym +, -, *. *)
Theorem T1_binary : forall op grid A B,
  Pi grid (lift2 op A B) = slift2 op (Pi grid A) (Pi grid B).
Proof. reflexivity. Qed.

Theorem T1_scalar : forall c grid A,
  Pi grid (lift1 (Rmult c) A) = slift1 (Rmult c) (Pi grid A).
Proof. reflexivity. Qed.

Theorem T1_constants : forall c grid, Pi grid (oconst c) = sconst c.
Proof. reflexivity. Qed.

(* Brakujacy lemat: funkcje progowe, np. phi x = Rmax 0 (x - W). *)
Theorem L_threshold : forall phi grid A,
  Pi grid (lift1 phi A) = slift1 phi (Pi grid A).
Proof. reflexivity. Qed.

(* ---------- Twierdzenie 2 ---------- *)

Definition sadd := slift2 Rplus.
Definition ssub := slift2 Rminus.
Definition sopp := slift1 Ropp.

Ltac stepeq := intros; unfold sadd, ssub, sopp, slift1, slift2, sconst;
  repeat match goal with X : Step |- _ => destruct X end; simpl;
  f_equal; extensionality k; ring.

Theorem T2_assoc : forall A B C, sadd A (sadd B C) = sadd (sadd A B) C.
Proof. stepeq. Qed.
Theorem T2_comm : forall A B, sadd A B = sadd B A.
Proof. stepeq. Qed.
Theorem T2_zero : forall A, sadd A (sconst 0) = A.
Proof. stepeq. Qed.
Theorem T2_inverse : forall A, sadd A (sopp A) = sconst 0.
Proof. stepeq. Qed.
Theorem T2_self_sub : forall A, ssub A A = sconst 0.
Proof. stepeq. Qed.
Theorem T2_cancel : forall A B, ssub (sadd A B) B = A.
Proof. stepeq. Qed.

(* Czego Tw. 2 NIE daje: ogolna szerokosc roznicy. *)
Definition delta (A : Step) k := snd A k - fst A k.
Definition span (A : Step) k := Rabs (delta A k).

Theorem span_sub : forall A B k, span (ssub A B) k = Rabs (delta A k - delta B k).
Proof. intros. unfold span, delta, ssub, slift2; simpl. f_equal; ring. Qed.

Theorem span_sub_le_interval : forall A B k,
  span (ssub A B) k <= span A k + span B k.
Proof.
  intros. rewrite span_sub. unfold span, Rminus.
  eapply Rle_trans. apply Rabs_triang. rewrite Rabs_Ropp. lra.
Qed.

(* Przeciwne skierowania: szerokosc DOKLADNIE jak w arytmetyce przedzialowej. *)
Theorem span_sub_opposite : forall A B k,
  0 <= delta A k -> delta B k <= 0 -> span (ssub A B) k = span A k + span B k.
Proof.
  intros. rewrite span_sub. unfold span.
  rewrite (Rabs_pos_eq (delta A k)) by lra.
  rewrite (Rabs_left1 (delta B k)) by lra.
  rewrite Rabs_pos_eq by lra. ring.
Qed.

(* ---------- Twierdzenie 3, czesc 1 ---------- *)

Theorem T3_1_pos : forall grid A,
  (forall a, 0 <= a <= 1 -> fst A a <= snd A a) ->
  forall k, 0 <= grid k <= 1 -> 0 <= delta (Pi grid A) k.
Proof. intros grid A H k Hk. unfold delta, Pi; simpl. specialize (H _ Hk). lra. Qed.

(* Kontrprzyklad: alpha_0 > 0. Trojkatna, niezdegenerowana liczba o dodatnim
   skierowaniu staje sie po probkowaniu liczba ostra 1. *)
Definition Aloss : OFN := (fun a => Rmin (2 * a) 1, fun a => 2 - Rmin (2 * a) 1).

Theorem orientation_lost : forall grid,
  (forall k, 1/2 <= grid k) -> Pi grid Aloss = sconst 1.
Proof.
  intros grid H. unfold Pi, Aloss, sconst; simpl.
  f_equal; extensionality k; specialize (H k); rewrite Rmin_right by lra; ring.
Qed.
Theorem Aloss_nondegenerate : fst Aloss 0 < snd Aloss 0.
Proof. unfold Aloss; simpl. rewrite Rmin_left by lra. lra. Qed.

(* Naprawa: alpha_0 = 0 i monotoniczne galezie => skierowanie wykrywalne. *)
Theorem orientation_detected : forall A : OFN,
  (forall a, 0 <= a <= 1 -> fst A 0 <= fst A a) ->
  (forall a, 0 <= a <= 1 -> snd A a <= snd A 0) ->
  (forall a, 0 <= a <= 1 -> fst A a <= snd A a) ->
  snd A 0 - fst A 0 = 0 ->
  forall a, 0 <= a <= 1 -> snd A a = fst A a.
Proof.
  intros A Hf Hg Ho H0 a Ha.
  specialize (Hf a Ha); specialize (Hg a Ha); specialize (Ho a Ha). lra.
Qed.

(* ---------- Twierdzenie 3, czesc 2: KONTRPRZYKLAD ---------- *)

Fixpoint sumf (f : nat -> R) (n : nat) : R :=
  match n with O => 0 | S m => sumf f m + f m end.

(* K = N + 2 punktow, alpha_k = (k/(K-1))^2, gamma_k = 1/K,
   f(a) = a, g(a) = 2 - a, w_f = 1, w_g = 0, czyli h(a) = a. *)
Definition KK (N : nat) := INR N + 2.
Definition ggrid (N k : nat) := (INR k / (KK N - 1)) ^ 2.
Definition gam (N k : nat) := / KK N.

Lemma KK_pos : forall N, 2 <= KK N.
Proof. intro N. unfold KK. pose proof (pos_INR N). lra. Qed.

Theorem cex_weights_sum : forall N, sumf (gam N) (N + 2) = 1.
Proof.
  intro N. assert (E : forall n, sumf (gam N) n = INR n * / KK N).
  { induction n; cbn [sumf]. simpl; ring. rewrite IHn, S_INR. unfold gam; ring. }
  rewrite E, plus_INR. simpl (INR 2). pose proof (KK_pos N).
  unfold KK in *. field. lra.
Qed.

Lemma sum_sq : forall c n,
  sumf (fun k => c * INR k ^ 2) n = c * ((INR n - 1) * INR n * (2 * INR n - 1) / 6).
Proof.
  intros c n; induction n; cbn [sumf]. simpl; field.
  rewrite IHn, S_INR. field.
Qed.

Lemma sumf_ext : forall f g n, (forall k, f k = g k) -> sumf f n = sumf g n.
Proof. intros f g n H; induction n; simpl; [reflexivity | rewrite IHn, H; reflexivity]. Qed.

Theorem cex_value : forall N,
  sumf (fun k => gam N k * ggrid N k) (N + 2) = 1/3 + / (6 * (KK N - 1)).
Proof.
  intro N. pose proof (KK_pos N).
  rewrite (sumf_ext _ (fun k => (/ KK N * / (KK N - 1) ^ 2) * INR k ^ 2)).
  2:{ intro k. unfold gam, ggrid. field. lra. }
  rewrite sum_sq, plus_INR. simpl (INR 2).
  replace (INR N + (1 + 1)) with (KK N) by (unfold KK; ring).
  field. lra.
Qed.

(* Siatka sie zageszcza: oczko <= 2/(K-1). *)
Theorem cex_mesh : forall N k, (k < N + 1)%nat ->
  0 < ggrid N (S k) - ggrid N k <= 2 / (KK N - 1).
Proof.
  intros N k Hk. pose proof (KK_pos N) as HK. pose proof (pos_INR k) as Hp.
  assert (Hle : INR k + 1 <= KK N - 1).
  { rewrite <- S_INR. replace (KK N - 1) with (INR (N + 1)).
    apply le_INR; lia. rewrite plus_INR; unfold KK; simpl; ring. }
  set (d := KK N - 1) in *. assert (Hd : 1 <= d) by (unfold d; lra).
  unfold ggrid. fold d. rewrite S_INR.
  replace (((INR k + 1) / d) ^ 2 - (INR k / d) ^ 2)
    with ((2 * INR k + 1) / d * / d) by (field; lra).
  assert (Hi : 0 < / d) by (apply Rinv_0_lt_compat; lra).
  split.
  - apply Rmult_lt_0_compat; [apply Rmult_lt_0_compat; lra | lra].
  - unfold Rdiv at 2. apply Rmult_le_compat_r. lra.
    apply Rle_div_l; lra.
Qed.

Lemma exact_integral : is_RInt (fun a => a) 0 1 (1/2).
Proof.
  replace (1/2) with (minus (1 ^ 2 / 2) (0 ^ 2 / 2))
    by (unfold minus, plus, opp; simpl; field).
  apply (is_RInt_derive (fun a => a ^ 2 / 2) (fun a => a)).
  - intros x _. auto_derive; [exact I | field].
  - intros x _. apply continuous_id.
Qed.

(* Dla K >= 4 blad jest zawsze >= 1/9, wiec Phi_K NIE zbiega do Phi. *)
Theorem T3_2_false_as_stated : forall N, (2 <= N)%nat ->
  1/2 - sumf (fun k => gam N k * ggrid N k) (N + 2) >= 1/9.
Proof.
  intros N HN. rewrite cex_value.
  assert (2 <= INR N) by (apply (le_INR 2); exact HN).
  assert (/ (6 * (KK N - 1)) <= / 18).
  { apply Rinv_le_contravar; unfold KK; lra. }
  lra.
Qed.

(* ---------- Twierdzenie 3, czesc 2: WERSJA POPRAWIONA ---------- *)

(* Komorki [x_k, x_{k+1}], punkt t_k w komorce, waga = dlugosc komorki. *)
Theorem T3_2_fixed : forall (h : R -> R) (x t : nat -> R) (eps : R) (n : nat),
  (forall a, continuous h a) ->
  (forall k, (k < n)%nat -> x k <= x (S k)) ->
  (forall k u, (k < n)%nat -> x k <= u <= x (S k) -> Rabs (h u - h (t k)) <= eps) ->
  Rabs (RInt h (x 0%nat) (x n) - sumf (fun k => (x (S k) - x k) * h (t k)) n)
    <= eps * (x n - x 0%nat).
Proof.
  intros h x t eps n Hc. induction n; intros Hx Hosc.
  - simpl. rewrite RInt_point. unfold zero; simpl.
    replace (0 - 0) with 0 by ring. rewrite Rabs_R0. lra.
  - assert (ex : forall a b, ex_RInt h a b)
      by (intros; apply (ex_RInt_continuous (V:=R_CompleteNormedModule)); intros; apply Hc).
    assert (IH := IHn (fun k Hk => Hx k (Nat.lt_lt_succ_r _ _ Hk))
                      (fun k u Hk => Hosc k u (Nat.lt_lt_succ_r _ _ Hk))).
    assert (Hn : x n <= x (S n)) by (apply Hx; lia).
    rewrite <- (RInt_Chasles h (x 0%nat) (x n) (x (S n))) by apply ex.
    assert (Hcell : Rabs (RInt h (x n) (x (S n)) - (x (S n) - x n) * h (t n))
                    <= (x (S n) - x n) * eps).
    { replace (RInt h (x n) (x (S n)) - (x (S n) - x n) * h (t n))
        with (RInt (fun u => h u - h (t n)) (x n) (x (S n))).
      - apply (abs_RInt_le_const (fun u => h u - h (t n))); [exact Hn | |].
        + apply (ex_RInt_minus h (fun _ => h (t n))); [apply ex | apply ex_RInt_const].
        + intros u Hu. apply Hosc; [lia | exact Hu].
      - rewrite (RInt_minus h (fun _ => h (t n))) by (apply ex || apply ex_RInt_const).
        rewrite RInt_const. reflexivity. }
    cbn [sumf]. change plus with Rplus.
    replace (RInt h (x 0%nat) (x n) + RInt h (x n) (x (S n)) -
             (sumf (fun k => (x (S k) - x k) * h (t k)) n + (x (S n) - x n) * h (t n)))
      with ((RInt h (x 0%nat) (x n) - sumf (fun k => (x (S k) - x k) * h (t k)) n) +
            (RInt h (x n) (x (S n)) - (x (S n) - x n) * h (t n))) by ring.
    eapply Rle_trans. apply Rabs_triang. lra.
Qed.

(* Rownosc w Tw. 2 pkt 2 wtedy i tylko wtedy, gdy delta_A * delta_B <= 0. *)
Theorem span_sub_eq_iff : forall A B k,
  span (ssub A B) k = span A k + span B k <-> delta A k * delta B k <= 0.
Proof.
  intros. rewrite span_sub. unfold span.
  generalize (delta A k) (delta B k); intros x y.
  split; unfold Rabs; repeat destruct Rcase_abs; intros; nra.
Qed.

(* Tw. 3 pkt 2: alpha_0 = 0, liczba wlasciwa wypukla, delta = 0 => liczba ostra. *)
Theorem crisp_if_delta0_zero : forall A : OFN,
  (forall a, 0 <= a <= 1 -> fst A 0 <= fst A a) ->
  (forall a, 0 <= a <= 1 -> snd A a <= snd A 0) ->
  (forall a, 0 <= a <= 1 -> fst A a <= snd A a) ->
  snd A 0 - fst A 0 = 0 ->
  forall a, 0 <= a <= 1 -> fst A a = fst A 0 /\ snd A a = fst A 0.
Proof.
  intros A Hf Hg Ho H0 a Ha.
  specialize (Hf a Ha); specialize (Hg a Ha); specialize (Ho a Ha). lra.
Qed.

(* Stwierdzenie 4: kombinacja wypukla wartosci w wezlach. *)
Theorem P4_interpolation : forall y u v s eps,
  0 <= s <= 1 -> Rabs (y - u) <= eps -> Rabs (y - v) <= eps ->
  Rabs (y - ((1 - s) * u + s * v)) <= eps.
Proof.
  intros y u v s eps Hs Hu Hv.
  apply Rabs_le_between in Hu. apply Rabs_le_between in Hv.
  apply Rabs_le_between. nra.
Qed.

Print Assumptions T3_2_fixed.
Print Assumptions T3_2_false_as_stated.

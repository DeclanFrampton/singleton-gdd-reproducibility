import GDDBase
namespace GDD
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def cert0 : List (List Nat) := [[0, 1, 3, 6], [0, 5, 2, 4], [0, 5, 1, 4]]
theorem cert0_valid : valid 6 6 3 cert0 = true := by decide
#print axioms cert0_valid
def cert1 : List (List Nat) := [[0, 1, 6, 10], [0, 8, 7, 6], [0, 3, 1, 7], [0, 4, 2, 9], [0, 8, 3, 7]]
theorem cert1_valid : valid 10 6 3 cert1 = true := by decide
#print axioms cert1_valid
def cert2 : List (List Nat) := [[0, 9, 6, 10], [0, 4, 2, 1], [0, 6, 2, 5], [0, 9, 7, 5], [0, 7, 6, 2], [0, 7, 1, 8], [0, 2, 5, 7]]
theorem cert2_valid : valid 10 8 3 cert2 = true := by decide
#print axioms cert2_valid
def cert3 : List (List Nat) := [[0, 4, 8, 10], [0, 9, 8, 3], [0, 7, 6, 9], [0, 2, 5, 7]]
theorem cert3_valid : valid 10 4 3 cert3 = true := by decide
#print axioms cert3_valid
def cert4 : List (List Nat) := [[0, 8, 10, 14], [0, 3, 12, 13], [0, 3, 11, 5], [0, 2, 7, 6], [0, 1, 10, 13], [0, 1, 10, 7], [0, 2, 7, 10]]
theorem cert4_valid : valid 14 6 3 cert4 = true := by decide
#print axioms cert4_valid
def cert5 : List (List Nat) := [[0, 6, 12, 18], [0, 4, 10, 5], [0, 1, 3, 8], [0, 17, 6, 14], [0, 9, 2, 6], [0, 16, 2, 5], [0, 1, 9, 10]]
theorem cert5_valid : valid 18 4 1 cert5 = true := by decide
#print axioms cert5_valid
def cert6 : List (List Nat) := [[0, 6, 12, 18], [0, 6, 12, 18], [0, 13, 14, 18], [0, 11, 3, 14], [0, 2, 16, 12], [0, 3, 17, 5], [0, 14, 4, 13], [0, 5, 12, 17], [0, 3, 16, 17], [0, 8, 15, 17], [0, 15, 9, 8], [0, 12, 10, 7], [0, 16, 5, 8], [0, 7, 9, 16]]
theorem cert6_valid : valid 18 8 5 cert6 = true := by decide
#print axioms cert6_valid
def cert7 : List (List Nat) := [[0, 7, 3, 18], [0, 16, 12, 1], [0, 13, 15, 7], [0, 2, 13, 8], [0, 4, 3, 16], [0, 8, 17, 6], [0, 13, 9, 6], [0, 9, 17, 1], [0, 1, 4, 14]]
theorem cert7_valid : valid 18 6 3 cert7 = true := by decide
#print axioms cert7_valid
def cert8 : List (List Nat) := [[0, 4, 15, 19], [0, 1, 16, 17], [0, 7, 18, 13], [0, 1, 18, 13], [0, 14, 10, 17], [0, 2, 9, 12], [0, 3, 18, 8], [0, 6, 14, 2], [0, 4, 10, 11], [0, 3, 17, 9], [0, 14, 8, 17]]
theorem cert8_valid : valid 19 7 3 cert8 = true := by decide
#print axioms cert8_valid
def cert9 : List (List Nat) := [[0, 11, 5, 19], [0, 6, 5, 3], [0, 11, 7, 2], [0, 16, 1, 9], [0, 14, 13, 12], [0, 18, 10, 15], [0, 2, 6, 9], [0, 8, 6, 15]]
theorem cert9_valid : valid 19 5 3 cert9 = true := by decide
#print axioms cert9_valid
def cert10 : List (List Nat) := [[0, 3, 4, 22], [0, 1, 20, 10], [0, 6, 4, 7], [0, 9, 17, 1], [0, 15, 6, 20], [0, 5, 6, 15], [0, 18, 10, 15], [0, 19, 16, 14], [0, 12, 10, 1], [0, 7, 14, 18], [0, 17, 13, 11]]
theorem cert10_valid : valid 22 6 3 cert10 = true := by decide
#print axioms cert10_valid
def cert11 : List (List Nat) := [[0, 17, 7, 22], [0, 18, 11, 8], [0, 21, 18, 16], [0, 17, 4, 10], [0, 9, 13, 8], [0, 1, 17, 13], [0, 11, 20, 10], [0, 1, 3, 4], [0, 17, 15, 7], [0, 16, 7, 8], [0, 14, 16, 20], [0, 7, 2, 3], [0, 14, 3, 8], [0, 13, 3, 6], [0, 2, 11, 13]]
theorem cert11_valid : valid 22 8 3 cert11 = true := by decide
#print axioms cert11_valid
def cert12 : List (List Nat) := [[0, 12, 13, 22], [0, 5, 12, 19], [0, 4, 3, 16], [0, 14, 18, 12], [0, 1, 20, 3], [0, 20, 15, 11], [0, 1, 14, 8], [0, 5, 11, 16]]
theorem cert12_valid : valid 22 4 3 cert12 = true := by decide
#print axioms cert12_valid
def cert13 : List (List Nat) := [[0, 14, 9, 26], [0, 24, 14, 1], [0, 3, 11, 20], [0, 1, 16, 10], [0, 25, 20, 2], [0, 19, 14, 23], [0, 12, 18, 25], [0, 11, 22, 18], [0, 4, 2, 21], [0, 6, 16, 18], [0, 13, 15, 10], [0, 1, 19, 23], [0, 11, 25, 6]]
theorem cert13_valid : valid 26 6 3 cert13 = true := by decide
#print axioms cert13_valid
def cert14 : List (List Nat) := [[0, 27, 1, 38], [0, 33, 35, 18], [0, 21, 2, 27], [0, 21, 31, 2], [0, 5, 23, 13], [0, 21, 37, 11], [0, 9, 33, 3], [0, 34, 14, 3], [0, 14, 20, 27], [0, 34, 29, 35], [0, 25, 17, 1], [0, 12, 29, 5], [0, 23, 36, 3], [0, 14, 37, 15], [0, 19, 3, 29], [0, 34, 23, 30], [0, 8, 34, 28], [0, 25, 32, 16], [0, 34, 36, 26]]
theorem cert14_valid : valid 38 6 3 cert14 = true := by decide
#print axioms cert14_valid
def cert15 : List (List Nat) := [[0, 28, 29, 50], [0, 4, 43, 47], [0, 48, 33, 3], [0, 47, 18, 37], [0, 35, 45, 38], [0, 21, 27, 8], [0, 12, 14, 48], [0, 45, 21, 46], [0, 33, 1, 42], [0, 35, 8, 37], [0, 5, 32, 16], [0, 40, 9, 10], [0, 13, 28, 26], [0, 22, 17, 7], [0, 35, 39, 9], [0, 24, 38, 7], [0, 1, 27, 5], [0, 18, 38, 6], [0, 8, 20, 42], [0, 14, 25, 11], [0, 33, 37, 6], [0, 42, 49, 33], [0, 31, 2, 25], [0, 47, 41, 11], [0, 26, 32, 10]]
theorem cert15_valid : valid 50 6 3 cert15 = true := by decide
#print axioms cert15_valid
def cert16 : List (List Nat) := [[0, 2, 4, 6], [0, 5, 4, 1], [0, 2, 3, 5]]
theorem cert16_valid : valid 6 4 1 cert16 = true := by decide
#print axioms cert16_valid
def cert17 : List (List Nat) := [[0, 2, 4, 6], [0, 2, 4, 6], [0, 3, 4, 6], [0, 3, 5, 4], [0, 4, 1, 5], [0, 1, 3, 4]]
theorem cert17_valid : valid 6 8 5 cert17 = true := by decide
#print axioms cert17_valid
def cert18 : List (List Nat) := [[0, 5, 2, 7], [0, 3, 6, 4], [0, 1, 2, 6]]
theorem cert18_valid : valid 7 5 3 cert18 = true := by decide
#print axioms cert18_valid
def cert19 : List (List Nat) := [[0, 5, 2, 7], [0, 5, 4, 6], [0, 3, 6, 1], [0, 4, 1, 3]]
theorem cert19_valid : valid 7 7 3 cert19 = true := by decide
#print axioms cert19_valid
def cert20 : List (List Nat) := [[0, 7, 1, 8], [0, 7, 3, 5], [0, 3, 4, 1], [0, 2, 6, 5]]
theorem cert20_valid : valid 8 6 3 cert20 = true := by decide
#print axioms cert20_valid
def cert21 : List (List Nat) := [[0, 48, 15, 74], [0, 60, 36, 50], [0, 42, 67, 7], [0, 28, 31, 19], [0, 60, 18, 47], [0, 32, 2, 70], [0, 59, 27, 6], [0, 22, 24, 41], [0, 7, 37, 59], [0, 16, 57, 43], [0, 8, 18, 39], [0, 29, 51, 47], [0, 31, 71, 54], [0, 54, 29, 56], [0, 12, 46, 1], [0, 65, 54, 4], [0, 55, 17, 14], [0, 34, 64, 59], [0, 16, 46, 17], [0, 51, 15, 26], [0, 26, 13, 43], [0, 23, 2, 1], [0, 6, 35, 43], [0, 28, 65, 23], [0, 69, 15, 7], [0, 72, 9, 5], [0, 40, 53, 41], [0, 8, 54, 64], [0, 30, 26, 65], [0, 68, 6, 71], [0, 73, 6, 25], [0, 26, 24, 34], [0, 71, 53, 58], [0, 33, 49, 22], [0, 28, 16, 36], [0, 69, 34, 58], [0, 70, 32, 51]]
theorem cert21_valid : valid 74 6 3 cert21 = true := by decide
#print axioms cert21_valid
end GDD

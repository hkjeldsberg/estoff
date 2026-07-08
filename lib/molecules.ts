export type Element = "C" | "H" | "N" | "O" | "S" | "Na" | "K" | "P" | "Cl";

export interface Atom {
  element: Element;
  position: [number, number, number];
}

export interface MoleculeModel {
  label: string;
  atoms: Atom[];
  bonds: [number, number][];
}

// CPK-style coloring used by MoleculeViewer.
export const ELEMENT_COLOR: Record<Element, string> = {
  C: "#2b2f33",
  H: "#f0f0f0",
  N: "#3b5bdb",
  O: "#d64545",
  S: "#c9a227",
  Na: "#8e44ad",
  K: "#7a3fa0",
  P: "#e07b39",
  Cl: "#3d9140",
};

export const ELEMENT_RADIUS: Record<Element, number> = {
  C: 0.32,
  H: 0.2,
  N: 0.32,
  O: 0.32,
  S: 0.38,
  Na: 0.45,
  K: 0.5,
  P: 0.4,
  Cl: 0.4,
};

/** Six ring atoms (a hexagon) in the XY plane around `center`, e.g. a benzene or pyranose ring. */
function hexagonRing(
  center: [number, number, number],
  radius: number,
  elements: Element[]
): Atom[] {
  return elements.map((element, i) => {
    const angle = (Math.PI / 3) * i;
    return {
      element,
      position: [
        center[0] + radius * Math.cos(angle),
        center[1] + radius * Math.sin(angle),
        center[2],
      ],
    };
  });
}

function ringBonds(startIndex: number): [number, number][] {
  const bonds: [number, number][] = [];
  for (let i = 0; i < 6; i++) {
    bonds.push([startIndex + i, startIndex + ((i + 1) % 6)]);
  }
  return bonds;
}

// ---------------------------------------------------------------------------
// Aspartam (C14N2O5, heavy atoms only) — schematic skeleton: aspartic acid
// residue, amide bond, phenylalanine residue with its benzene ring, methyl ester.
// ---------------------------------------------------------------------------
const aspartam: MoleculeModel = {
  label: "Aspartam (C14H18N2O5)",
  atoms: [
    { element: "O", position: [-6, 0, 0] }, // 0  carboxylic -OH
    { element: "C", position: [-5, 0.3, 0] }, // 1  carboxylic C
    { element: "O", position: [-5, 1.5, 0] }, // 2  carboxylic =O
    { element: "C", position: [-4, -0.3, 0] }, // 3  alpha C (Asp)
    { element: "N", position: [-4, -1.5, 0] }, // 4  amino N
    { element: "C", position: [-3, 0.3, 0] }, // 5  beta CH2 (Asp)
    { element: "C", position: [-2, -0.3, 0] }, // 6  amide carbonyl C
    { element: "O", position: [-2, -1.5, 0] }, // 7  amide =O
    { element: "N", position: [-1, 0.3, 0] }, // 8  amide N
    { element: "C", position: [0, -0.3, 0] }, // 9  alpha C (Phe)
    { element: "C", position: [0.5, -1.5, -0.5] }, // 10 beta CH2 to ring
    ...hexagonRing([1.5, -2.5, -0.5], 1.1, ["C", "C", "C", "C", "C", "C"]), // 11-16 benzene
    { element: "C", position: [1, 0.3, 0] }, // 17 ester carbonyl C
    { element: "O", position: [1, 1.5, 0] }, // 18 ester =O
    { element: "O", position: [2, -0.3, 0] }, // 19 ester -O-
    { element: "C", position: [3, 0.3, 0] }, // 20 methyl C
  ],
  bonds: [
    [0, 1],
    [1, 2],
    [1, 3],
    [3, 4],
    [3, 5],
    [5, 6],
    [6, 7],
    [6, 8],
    [8, 9],
    [9, 10],
    [10, 11],
    ...ringBonds(11),
    [9, 17],
    [17, 18],
    [17, 19],
    [19, 20],
  ],
};

// ---------------------------------------------------------------------------
// Linolsyre / linoleic acid (C18H32O2) — representative fatty acid found in
// frøoljer. Zigzag carbon chain with two cis kinks marking the omega-6
// double bonds.
// ---------------------------------------------------------------------------
function fattyAcidChain(carbons: number, doubleBondAfter: number[]): MoleculeModel {
  const atoms: Atom[] = [
    { element: "O", position: [-1, 0.9, 0] },
    { element: "O", position: [-1, -0.9, 0] },
  ];
  const bonds: [number, number][] = [];
  let x = 0;
  let y = 0;
  let direction = 1;
  let prevIndex = -1;
  for (let c = 1; c <= carbons; c++) {
    const isKink = doubleBondAfter.includes(c);
    y = direction * 0.5;
    atoms.push({ element: "C", position: [x, y, 0] });
    const index = atoms.length - 1;
    if (c === 1) {
      bonds.push([0, index]);
      bonds.push([1, index]);
    } else {
      bonds.push([prevIndex, index]);
    }
    prevIndex = index;
    x += isKink ? 0.75 : 1;
    direction = isKink ? direction : -direction;
  }
  return { label: "Linolsyre (C18H32O2)", atoms, bonds };
}

const froeoljer = fattyAcidChain(18, [9, 12]);

// ---------------------------------------------------------------------------
// Karragenan — schematic repeat unit: two linked galactose-based rings
// (the alternating disaccharide backbone) with one sulfate ester group,
// the structural feature most discussed in the safety debate.
// ---------------------------------------------------------------------------
const karragenan: MoleculeModel = {
  label: "Karragenan, repeterende disakkaridenhet",
  atoms: [
    ...hexagonRing([-2, 0, 0], 1.1, ["C", "C", "O", "C", "C", "C"]), // 0-5 ring A
    ...hexagonRing([2, 0, 0], 1.1, ["C", "C", "O", "C", "C", "C"]), // 6-11 ring B
    { element: "O", position: [0, 0, 0] }, // 12 glycosidic bridge O
    { element: "O", position: [-2, -1.9, 0] }, // 13 ester O to ring
    { element: "S", position: [-2, -3, 0] }, // 14 sulfate S
    { element: "O", position: [-2.9, -3.6, 0] }, // 15 sulfate =O
    { element: "O", position: [-1.1, -3.6, 0] }, // 16 sulfate =O
    { element: "O", position: [-2, -4.2, 0] }, // 17 sulfate =O
  ],
  bonds: [
    ...ringBonds(0),
    ...ringBonds(6),
    [0, 12],
    [12, 6],
    [3, 13],
    [13, 14],
    [14, 15],
    [14, 16],
    [14, 17],
  ],
};

// ---------------------------------------------------------------------------
// Polyol chain builder — sugar alcohols are a zig-zag carbon backbone with
// one hydroxyl oxygen hanging off each carbon (xylitol, erythritol, sorbitol).
// ---------------------------------------------------------------------------
function polyol(carbons: number, label: string): MoleculeModel {
  const atoms: Atom[] = [];
  const bonds: [number, number][] = [];
  let prevCarbon = -1;
  for (let c = 0; c < carbons; c++) {
    const y = c % 2 === 0 ? 0.4 : -0.4;
    atoms.push({ element: "C", position: [c * 1, y, 0] });
    const carbonIndex = atoms.length - 1;
    if (prevCarbon >= 0) bonds.push([prevCarbon, carbonIndex]);
    // hydroxyl oxygen alternating above/below the backbone
    atoms.push({ element: "O", position: [c * 1, y > 0 ? 1.6 : -1.6, 0] });
    bonds.push([carbonIndex, atoms.length - 1]);
    prevCarbon = carbonIndex;
  }
  return { label, atoms, bonds };
}

const xylitol = polyol(5, "Xylitol (C5H12O5)");
const erythritol = polyol(4, "Erythritol (C4H10O4)");
const sorbitol = polyol(6, "Sorbitol (C6H14O6)");

// ---------------------------------------------------------------------------
// Dekstrose / glukose — pyranose ring (five C + one ring O) with hydroxyls.
// ---------------------------------------------------------------------------
const dekstrose: MoleculeModel = {
  label: "Glukose (C6H12O6)",
  atoms: [
    ...hexagonRing([0, 0, 0], 1.1, ["O", "C", "C", "C", "C", "C"]), // 0 ring O, 1-5 ring C
    { element: "O", position: [1.6, 1.6, 0] }, // 6 OH on C1
    { element: "O", position: [2.6, 0, 0] }, // 7 OH on C2
    { element: "O", position: [1.1, -1.9, 0] }, // 8 OH on C3
    { element: "C", position: [-1.6, 1.6, 0.4] }, // 9 CH2 (C6)
    { element: "O", position: [-2.6, 2.2, 0.4] }, // 10 OH on C6
  ],
  bonds: [
    ...ringBonds(0),
    [1, 6],
    [2, 7],
    [3, 8],
    [5, 9],
    [9, 10],
  ],
};

// ---------------------------------------------------------------------------
// Acesulfam K — schematic oxathiazinone-dioxide ring with the potassium ion.
// ---------------------------------------------------------------------------
const acesulfamK: MoleculeModel = {
  label: "Acesulfam K (C4H4KNO4S)",
  atoms: [
    ...hexagonRing([0, 0, 0], 1.1, ["N", "S", "O", "C", "C", "C"]), // 0 N, 1 S, 2 ring O, 3-5 C
    { element: "O", position: [1.2, -1.6, 0] }, // 6 S=O
    { element: "O", position: [2.4, 0.4, 0] }, // 7 S=O
    { element: "O", position: [-1.6, -1.6, 0] }, // 8 C=O carbonyl
    { element: "K", position: [-1.4, 2.2, 0] }, // 9 K+ ion
  ],
  bonds: [
    ...ringBonds(0),
    [1, 6],
    [1, 7],
    [5, 8],
    [0, 9],
  ],
};

// ---------------------------------------------------------------------------
// Sukralose — sucrose-like two rings joined by an oxygen bridge, with three
// chlorine substituents replacing hydroxyls (the defining feature).
// ---------------------------------------------------------------------------
const sukralose: MoleculeModel = {
  label: "Sukralose (C12H19Cl3O8)",
  atoms: [
    ...hexagonRing([-2, 0, 0], 1.1, ["O", "C", "C", "C", "C", "C"]), // 0-5 ring A
    ...hexagonRing([2.2, 0, 0], 1.0, ["O", "C", "C", "C", "C"]), // 6-10 ring B (5-membered furanose, 5 atoms)
    { element: "O", position: [0.1, 0, 0] }, // 11 glycosidic bridge O
    { element: "Cl", position: [-2, -2, 0] }, // 12 Cl on ring A
    { element: "Cl", position: [-3.6, 1.4, 0] }, // 13 Cl on ring A
    { element: "Cl", position: [3.4, -1.6, 0] }, // 14 Cl on ring B
    { element: "O", position: [-0.5, 1.6, 0] }, // 15 OH
    { element: "O", position: [3, 1.6, 0] }, // 16 OH
  ],
  bonds: [
    ...ringBonds(0),
    [6, 7],
    [7, 8],
    [8, 9],
    [9, 10],
    [10, 6],
    [1, 11],
    [11, 7],
    [3, 12],
    [5, 13],
    [8, 14],
    [2, 15],
    [9, 16],
  ],
};

// ---------------------------------------------------------------------------
// Natriumcyklamat — cyclohexane ring, amino nitrogen, sulfonate group, Na+.
// ---------------------------------------------------------------------------
const natriumcyklamat: MoleculeModel = {
  label: "Natriumcyklamat (C6H12NNaO3S)",
  atoms: [
    ...hexagonRing([-2, 0, 0], 1.1, ["C", "C", "C", "C", "C", "C"]), // 0-5 cyclohexyl
    { element: "N", position: [-0.2, 0, 0] }, // 6 N
    { element: "S", position: [1, 0, 0] }, // 7 S
    { element: "O", position: [1, 1.3, 0] }, // 8 S=O
    { element: "O", position: [1, -1.3, 0] }, // 9 S=O
    { element: "O", position: [2.2, 0, 0] }, // 10 S-O(-)
    { element: "Na", position: [3.4, 0, 0] }, // 11 Na+
  ],
  bonds: [
    ...ringBonds(0),
    [0, 6],
    [6, 7],
    [7, 8],
    [7, 9],
    [7, 10],
    [10, 11],
  ],
};

// ---------------------------------------------------------------------------
// Natriumnitritt — Na+ and the bent nitrite ion (N with two O).
// ---------------------------------------------------------------------------
const natriumnitritt: MoleculeModel = {
  label: "Natriumnitritt (NaNO2)",
  atoms: [
    { element: "N", position: [0, 0, 0] }, // 0
    { element: "O", position: [-1.1, 0.7, 0] }, // 1
    { element: "O", position: [1.1, 0.7, 0] }, // 2
    { element: "Na", position: [0, -1.6, 0] }, // 3
  ],
  bonds: [
    [0, 1],
    [0, 2],
    [0, 3],
  ],
};

// ---------------------------------------------------------------------------
// Glyfosat — N-(phosphonomethyl)glycine: a glycine end, a central amino N,
// and a phosphonate group (P with three O).
// ---------------------------------------------------------------------------
const glyfosat: MoleculeModel = {
  label: "Glyfosat (C3H8NO5P)",
  atoms: [
    { element: "O", position: [-4, 0.8, 0] }, // 0 carboxyl OH
    { element: "C", position: [-3, 0.2, 0] }, // 1 carboxyl C
    { element: "O", position: [-3, 1.5, 0] }, // 2 carboxyl =O
    { element: "C", position: [-2, -0.4, 0] }, // 3 CH2 (glycine)
    { element: "N", position: [-1, 0.2, 0] }, // 4 amino N
    { element: "C", position: [0, -0.4, 0] }, // 5 CH2 to phosphonate
    { element: "P", position: [1.2, 0.2, 0] }, // 6 P
    { element: "O", position: [1.2, 1.6, 0] }, // 7 P=O
    { element: "O", position: [2.4, -0.4, 0] }, // 8 P-OH
    { element: "O", position: [1.2, -1.2, 0] }, // 9 P-OH
  ],
  bonds: [
    [0, 1],
    [1, 2],
    [1, 3],
    [3, 4],
    [4, 5],
    [5, 6],
    [6, 7],
    [6, 8],
    [6, 9],
  ],
};

export const MOLECULES: Record<string, MoleculeModel> = {
  aspartam,
  froeoljer,
  karragenan,
  xylitol,
  erythritol,
  sorbitol,
  dekstrose,
  "acesulfam-k": acesulfamK,
  sukralose,
  natriumcyklamat,
  natriumnitritt,
  glyfosat,
};

export function getMoleculeModel(slug: string): MoleculeModel | null {
  return MOLECULES[slug] ?? null;
}

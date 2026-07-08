export type Element = "C" | "H" | "N" | "O" | "S";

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
};

export const ELEMENT_RADIUS: Record<Element, number> = {
  C: 0.32,
  H: 0.2,
  N: 0.32,
  O: 0.32,
  S: 0.38,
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

export const MOLECULES: Record<string, MoleculeModel> = {
  aspartam,
  froeoljer,
  karragenan,
};

export function getMoleculeModel(slug: string): MoleculeModel | null {
  return MOLECULES[slug] ?? null;
}

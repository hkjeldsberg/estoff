"use client";

import { useMemo, useRef } from "react";
import { Canvas, useFrame } from "@react-three/fiber";
import { OrbitControls } from "@react-three/drei";
import * as THREE from "three";
import { ELEMENT_COLOR, ELEMENT_RADIUS, type MoleculeModel } from "@/lib/molecules";

function Bond({ from, to }: { from: [number, number, number]; to: [number, number, number] }) {
  const { position, quaternion, length } = useMemo(() => {
    const start = new THREE.Vector3(...from);
    const end = new THREE.Vector3(...to);
    const mid = start.clone().add(end).multiplyScalar(0.5);
    const dir = end.clone().sub(start);
    const quat = new THREE.Quaternion().setFromUnitVectors(
      new THREE.Vector3(0, 1, 0),
      dir.clone().normalize()
    );
    return { position: mid, quaternion: quat, length: dir.length() };
  }, [from, to]);

  return (
    <mesh position={position} quaternion={quaternion}>
      <cylinderGeometry args={[0.07, 0.07, length, 10]} />
      <meshStandardMaterial color="#8a949c" />
    </mesh>
  );
}

function RotatingModel({ model }: { model: MoleculeModel }) {
  const group = useRef<THREE.Group>(null);
  useFrame((_, delta) => {
    if (group.current) group.current.rotation.y += delta * 0.35;
  });

  return (
    <group ref={group}>
      {model.atoms.map((atom, i) => (
        <mesh key={i} position={atom.position}>
          <sphereGeometry args={[ELEMENT_RADIUS[atom.element], 24, 24]} />
          <meshStandardMaterial color={ELEMENT_COLOR[atom.element]} />
        </mesh>
      ))}
      {model.bonds.map(([a, b], i) => (
        <Bond key={i} from={model.atoms[a].position} to={model.atoms[b].position} />
      ))}
    </group>
  );
}

export function MoleculeViewer({ model }: { model: MoleculeModel }) {
  return (
    <div className="exhibitc">
      <div className="relative h-72 w-full overflow-hidden" style={{ background: "var(--paper-card)" }}>
        <Canvas camera={{ position: [0, 2, 9], fov: 40 }}>
          <ambientLight intensity={0.7} />
          <directionalLight position={[5, 8, 5]} intensity={1.1} />
          <RotatingModel model={model} />
          <OrbitControls enablePan={false} autoRotate={false} />
        </Canvas>
        <div
          className="pointer-events-none absolute bottom-2 left-3 text-[11px] uppercase tracking-widest"
          style={{ opacity: 0.7 }}
        >
          {model.label}
        </div>
      </div>
    </div>
  );
}

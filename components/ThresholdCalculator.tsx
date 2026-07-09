import type { HarmThreshold } from "@/lib/types";

export function ThresholdCalculator({ thresholds }: { thresholds: HarmThreshold[] }) {
  if (thresholds.length === 0) return null;

  return (
    <div className="flex flex-col gap-4">
      <div className="ledger-wrap">
        <table className="ledger">
        <tbody>
          <tr>
            <th>ADI</th>
            <th>Norsk referanse</th>
            <th>Mengde for å nå ADI</th>
          </tr>
          {thresholds.map((t) => (
            <tr key={t.id}>
              <td>{t.adi_value ?? "—"}</td>
              <td>{t.norwegian_food_reference}</td>
              <td className="big">
                {t.amount_needed_value} {t.amount_needed_unit}
              </td>
            </tr>
          ))}
        </tbody>
        </table>
      </div>
      {thresholds
        .filter((t) => t.context_note)
        .map((t) => (
          <p key={t.id} style={{ fontSize: 13.5, opacity: 0.8 }}>
            {t.context_note}
          </p>
        ))}
    </div>
  );
}

export type SafetyRating = "green" | "yellow" | "red";

export interface Topic {
  id: string;
  slug: string;
  name: string;
  e_number: string | null;
  category: string;
  short_description: string;
  main_takeaway: string | null;
  safety_rating: SafetyRating;
  safety_rationale_short: string;
  chemical_formula: string | null;
  thumbnail_url: string | null;
  created_at: string;
}

export interface BreakdownComponent {
  id: string;
  topic_id: string;
  component_name: string;
  percentage_or_ratio: string | null;
  biological_role: string;
  natural_sources_comparison: string | null;
}

export interface HarmThreshold {
  id: string;
  topic_id: string;
  adi_value: string | null;
  norwegian_food_reference: string;
  amount_needed_value: number;
  amount_needed_unit: string;
  context_note: string | null;
}

export interface Reference {
  id: string;
  topic_id: string;
  title: string;
  authors: string | null;
  journal_or_organization: string;
  pub_year: number | null;
  url: string;
}

export interface TopicDetail {
  topic: Topic;
  breakdown: BreakdownComponent[];
  thresholds: HarmThreshold[];
  references: Reference[];
}

import { supabase, supabaseConfigured } from "./supabase";
import type { BreakdownComponent, HarmThreshold, Reference, Topic, TopicDetail } from "./types";

function assertConfigured() {
  if (!supabaseConfigured) {
    throw new Error(
      "Supabase er ikke konfigurert. Kopier .env.local.example til .env.local og fyll inn NEXT_PUBLIC_SUPABASE_URL og NEXT_PUBLIC_SUPABASE_ANON_KEY."
    );
  }
}

export async function getAllTopics(): Promise<Topic[]> {
  assertConfigured();
  const { data, error } = await supabase
    .from("topics")
    .select("*")
    .order("name", { ascending: true });

  if (error) throw new Error(`Kunne ikke hente temaer: ${error.message}`);
  return data ?? [];
}

export async function getTopicDetail(slug: string): Promise<TopicDetail | null> {
  assertConfigured();
  const { data: topic, error: topicError } = await supabase
    .from("topics")
    .select("*")
    .eq("slug", slug)
    .maybeSingle<Topic>();

  if (topicError) throw new Error(`Kunne ikke hente tema: ${topicError.message}`);
  if (!topic) return null;

  const [{ data: breakdown, error: breakdownError }, { data: thresholds, error: thresholdError }, { data: references, error: referenceError }] =
    await Promise.all([
      supabase
        .from("breakdown_components")
        .select("*")
        .eq("topic_id", topic.id)
        .returns<BreakdownComponent[]>(),
      supabase
        .from("harm_thresholds")
        .select("*")
        .eq("topic_id", topic.id)
        .returns<HarmThreshold[]>(),
      supabase
        .from("references")
        .select("*")
        .eq("topic_id", topic.id)
        .order("pub_year", { ascending: false })
        .returns<Reference[]>(),
    ]);

  if (breakdownError) throw new Error(`Kunne ikke hente nedbrytning: ${breakdownError.message}`);
  if (thresholdError) throw new Error(`Kunne ikke hente terskelverdier: ${thresholdError.message}`);
  if (referenceError) throw new Error(`Kunne ikke hente referanser: ${referenceError.message}`);

  return {
    topic,
    breakdown: breakdown ?? [],
    thresholds: thresholds ?? [],
    references: references ?? [],
  };
}

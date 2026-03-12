import { supabase } from "@/integrations/supabase/client";

export async function scheduleVisit(data: {
  lead_id: string;
  property_id: string;
  scheduled_at: string;
}) {

  const { error } = await supabase
    .from("visits")
    .insert([
      {
        lead_id: data.lead_id,
        property_id: data.property_id,
        scheduled_at: data.scheduled_at
      }
    ]);

  if (error) {
    console.error("Error scheduling visit:", error);
    throw error;
  }

}
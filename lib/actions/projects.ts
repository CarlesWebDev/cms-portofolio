"use server";
import { revalidateTag, updateTag } from "next/cache";
import { redirect } from "next/navigation";
import { requireAdmin } from "@/lib/supabase/server";
import { projectSchema, parseTechStack, uuidSchema, type ProjectInput } from "@/lib/validators";
import { SEED_PROJECTS } from "@/lib/seed-projects";
export type ActionState = {
    error?: string;
    success?: string;
};
const PUBLIC_TAGS = ["projects", "now", "achievements", "about", "contact", "settings"];
async function logActivity(supabase: NonNullable<Awaited<ReturnType<typeof requireAdmin>>["supabase"]>, entity: string, entityId: string | null, action: "create" | "update" | "delete", summary: string) {
    await supabase.from("activity_log").insert({ entity, entity_id: entityId, action, summary });
}
export async function saveProject(_prev: ActionState, formData: FormData): Promise<ActionState> {
    let id = String(formData.get("id") ?? "");
    const isNew = !id;
    const parsed = projectSchema.safeParse(Object.fromEntries(formData));
    if (!parsed.success) {
        return { error: parsed.error.issues[0]?.message ?? "Data tidak valid." };
    }
    const input = parsed.data as ProjectInput;
    const thumbnailId = String(formData.get("thumbnail_id") ?? "").trim();
    try {
        const { supabase } = await requireAdmin();
        const row = {
            title: input.title,
            slug: input.slug,
            category: input.category || null,
            year: input.year,
            status: input.status,
            summary: input.summary || null,
            live_url: input.live_url,
            repo_url: input.repo_url,
            tech_stack: parseTechStack(input.tech_stack ?? ""),
            cs_problem: input.cs_problem || null,
            cs_solution: input.cs_solution || null,
            cs_role: input.cs_role || null,
            cs_result: input.cs_result || null,
            thumbnail_id: thumbnailId && uuidSchema.safeParse(thumbnailId).success ? thumbnailId : null,
        };
        let error: string | null = null;
        if (isNew) {
            let sort_order = 0;
            const { data: last } = await supabase
                .from("projects")
                .select("sort_order")
                .order("sort_order", { ascending: false })
                .limit(1)
                .maybeSingle();
            sort_order = (last?.sort_order ?? 0) + 1;
            const { data, error: err } = await supabase
                .from("projects")
                .insert({ ...row, sort_order })
                .select("id")
                .single();
            error = err?.message ?? null;
            id = data?.id ?? id;
        }
        else {
            const { error: err } = await supabase
                .from("projects")
                .update(row)
                .eq("id", id);
            error = err?.message ?? null;
        }
        if (error) {
            return { error: `Gagal menyimpan: ${error}` };
        }
        await logActivity(supabase, "projects", id, isNew ? "create" : "update", isNew ? `Menambah projek ${input.title}` : `Mengubah projek ${input.title}`);
        if (input.status === "published") {
            revalidateTag("projects", "max");
        }
        updateTag("admin-projects");
    }
    catch (e) {
        return { error: e instanceof Error ? e.message : "Terjadi kesalahan." };
    }
    redirect(`/admin/projek?toast=${encodeURIComponent(isNew ? "Projek baru tersimpan ✓" : "Perubahan projek tersimpan ✓")}`);
}
export async function deleteProject(formData: FormData) {
    const rawId = String(formData.get("id") ?? "");
    const parsedId = uuidSchema.safeParse(rawId);
    if (!parsedId.success)
        return;
    const id = parsedId.data;
    const { supabase } = await requireAdmin();
    const { data: existing } = await supabase
        .from("projects")
        .select("title")
        .eq("id", id)
        .single();
    const { error } = await supabase.from("projects").delete().eq("id", id);
    if (error)
        return;
    await logActivity(supabase, "projects", id, "delete", `Menghapus projek ${existing?.title ?? id}`);
    revalidateTag("projects", "max");
    updateTag("admin-projects");
    redirect(`/admin/projek?toast=${encodeURIComponent("Projek dihapus ✓")}`);
}
export async function publishAll(_prev: ActionState, _formData: FormData): Promise<ActionState> {
    const { supabase } = await requireAdmin();
    try {
        for (const tag of PUBLIC_TAGS) {
            revalidateTag(tag, "max");
        }
        await supabase
            .from("publish_log")
            .insert({ status: "success", message: "Semua konten publik di-refresh." });
    }
    catch (e) {
        await supabase
            .from("publish_log")
            .insert({
            status: "failed",
            message: e instanceof Error ? e.message : "Gagal revalidate.",
        });
    }
    return { success: "Situs publik sudah di-refresh." };
}
export async function syncSeedProjects() {
    const { supabase } = await requireAdmin();
    const { data: existingRows } = await supabase
        .from("projects")
        .select("id, slug, live_url, repo_url, cs_solution");
    const existingBySlug = new Map((existingRows ?? []).map((r) => [r.slug as string, r]));
    let inserted = 0;
    let updated = 0;

    for (const item of SEED_PROJECTS) {
        const existing = existingBySlug.get(item.slug);
        if (existing) {
            await supabase
                .from("projects")
                .update({
                title: item.title,
                category: item.category,
                year: item.year,
                tech_stack: item.tech_stack,
                live_url: item.live_url ?? existing.live_url,
                repo_url: item.repo_url ?? existing.repo_url,
                cs_solution: item.cs_solution ?? existing.cs_solution,
                sort_order: item.sort_order,
            })
                .eq("id", existing.id);
            updated++;
        }
        else {
            await supabase.from("projects").insert({
                ...item,
                status: "published",
            });
            inserted++;
        }
    }

    await logActivity(supabase, "projects", null, "update", `Sync projek: ${inserted} ditambah, ${updated} diperbarui`);
    revalidateTag("projects", "max");
    updateTag("admin-projects");
    redirect(`/admin/projek?toast=${encodeURIComponent(`Sync selesai: ${inserted} ditambah, ${updated} diperbarui ✓`)}`);
}

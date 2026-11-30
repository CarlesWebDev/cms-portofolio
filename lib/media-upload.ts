"use client";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
export async function toWebp(file: File): Promise<{ blob: Blob; width: number; height: number }> {
    const bitmap = await createImageBitmap(file);
    try {
        const scale = Math.min(1, 1600 / bitmap.width);
        const width = Math.round(bitmap.width * scale);
        const height = Math.round(bitmap.height * scale);
        const canvas = document.createElement("canvas");
        canvas.width = width;
        canvas.height = height;
        canvas.getContext("2d")!.drawImage(bitmap, 0, 0, width, height);
        const blob = await new Promise<Blob>((resolve, reject) => {
            canvas.toBlob((b) => (b ? resolve(b) : reject(new Error("Gagal mengompres gambar."))), "image/webp", 0.8);
        });
        return { blob, width, height };
    } finally {
        bitmap.close();
    }
}
const ALLOWED_UPLOAD_TYPES = new Set(["image/png", "image/jpeg", "image/webp", "image/gif"]);
const MAX_UPLOAD_BYTES = 5 * 1024 * 1024;

export async function uploadMedia(file: File, compress = true) {
    if (!ALLOWED_UPLOAD_TYPES.has(file.type)) {
        throw new Error("Format gambar harus PNG, JPG, WebP, atau GIF.");
    }
    const supabase = createSupabaseBrowserClient();
    const compressed = compress ? await toWebp(file) : null;
    const blob = compressed ? compressed.blob : file;
    if (blob.size > MAX_UPLOAD_BYTES) {
        throw new Error("Ukuran gambar maksimal 5 MB.");
    }
    const width = compressed?.width ?? null;
    const height = compressed?.height ?? null;
    const base = file.name
        .replace(/\.[^.]+$/, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "")
        .slice(0, 40) || "gambar";
    const ext = compress ? "webp" : (file.name.split(".").pop() ?? "png");
    const path = `${base}-${Date.now()}.${ext}`;
    const mime = compress ? "image/webp" : file.type || "image/png";
    const { error: upErr } = await supabase.storage
        .from("media")
        .upload(path, blob, { contentType: mime });
    if (upErr)
        throw upErr;
    const { data } = supabase.storage.from("media").getPublicUrl(path);
    const publicUrl = data.publicUrl;
    const { data: media, error: dbErr } = await supabase
        .from("media")
        .insert({
        storage_path: path,
        url: publicUrl,
        filename: `${base}.${ext}`,
        size_bytes: blob.size,
        width,
        height,
        mime_type: mime,
    })
        .select()
        .single();
    if (dbErr)
        throw dbErr;
    return media as {
        id: string;
        url: string;
        filename: string;
    };
}

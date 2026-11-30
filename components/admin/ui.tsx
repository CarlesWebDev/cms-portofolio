"use client";
import { useFormStatus } from "react-dom";
import { useEffect, useSyncExternalStore } from "react";
import { Moon, Sun } from "@phosphor-icons/react";
export function SubmitButton({ children, className = "btn-primary", pending: pendingLabel = "Menyimpan…", }: {
    children: React.ReactNode;
    className?: string;
    pending?: string;
}) {
    const { pending } = useFormStatus();
    return (<button type="submit" className={className} disabled={pending}>
      {pending ? pendingLabel : children}
    </button>);
}
export function ConfirmSubmitButton({ children, message, className = "btn-danger", }: {
    children: React.ReactNode;
    message: string;
    className?: string;
}) {
    const { pending } = useFormStatus();
    return (<button type="submit" className={className} disabled={pending} onClick={(e) => {
            if (!window.confirm(message))
                e.preventDefault();
        }}>
      {pending ? "Menghapus…" : children}
    </button>);
}
const subscribeTheme = (cb: () => void) => {
    window.addEventListener("storage", cb);
    window.addEventListener("cms-theme-change", cb);
    return () => {
        window.removeEventListener("storage", cb);
        window.removeEventListener("cms-theme-change", cb);
    };
};
const getThemeSnapshot = () => localStorage.getItem("theme") === "dark";
const getServerThemeSnapshot = () => false;

export function ThemeToggle() {
    const dark = useSyncExternalStore(subscribeTheme, getThemeSnapshot, getServerThemeSnapshot);
    useEffect(() => {
        const root = document.documentElement;
        root.classList.toggle("dark", dark);
        root.classList.toggle("light", !dark);
    }, [dark]);
    return (<button type="button" aria-label={dark ? "Ganti ke mode terang" : "Ganti ke mode gelap"} title={dark ? "Mode terang" : "Mode gelap"} onClick={() => {
            const next = !dark;
            localStorage.setItem("theme", next ? "dark" : "light");
            window.dispatchEvent(new Event("cms-theme-change"));
        }} className="w-9 h-9 flex items-center justify-center border border-[var(--line)] text-[var(--muted)] hover:text-[var(--accent)] hover:border-[var(--accent)] transition-colors">
      {dark ? <Sun size={16} weight="bold" aria-hidden="true"/> : <Moon size={16} weight="bold" aria-hidden="true"/>}
    </button>);
}

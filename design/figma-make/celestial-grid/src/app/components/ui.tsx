import React from 'react';
import { clsx, type ClassValue } from 'clsx';
import { twMerge } from 'tailwind-merge';
import { motion } from 'motion/react';

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

export const GlassCard = ({ children, className, ...props }: any) => (
  <div 
    className={cn(
      "bg-white/40 dark:bg-white/[0.02] border border-white/60 dark:border-white/[0.05] rounded-2xl backdrop-blur-xl shadow-[0_4px_24px_rgba(0,0,0,0.05)] dark:shadow-[0_4px_24px_rgba(0,0,0,0.4)] transition-colors duration-500", 
      className
    )}
    {...props}
  >
    {children}
  </div>
);

export const ActionButton = ({ icon: Icon, label, onClick, active, disabled, variant = 'default', isLoading, className }: any) => {
  const variants = {
    default: "hover:bg-slate-100 dark:hover:bg-white/[0.06] hover:border-slate-300 dark:hover:border-white/[0.15] hover:text-slate-800 dark:hover:text-slate-100 text-slate-500 dark:text-slate-400 border-white/60 dark:border-white/[0.05]",
    primary: "hover:bg-cyan-50 dark:hover:bg-cyan-900/30 hover:border-cyan-300 dark:hover:border-cyan-500/50 hover:text-cyan-700 dark:hover:text-cyan-200 text-cyan-600 dark:text-cyan-500/80 border-cyan-200 dark:border-cyan-500/20",
    success: "hover:bg-emerald-50 dark:hover:bg-emerald-900/30 hover:border-emerald-300 dark:hover:border-emerald-500/50 hover:text-emerald-700 dark:hover:text-emerald-200 text-emerald-600 dark:text-emerald-500/80 border-emerald-200 dark:border-emerald-500/20",
    danger: "hover:bg-rose-50 dark:hover:bg-rose-900/30 hover:border-rose-300 dark:hover:border-rose-500/50 hover:text-rose-700 dark:hover:text-rose-200 text-rose-600 dark:text-rose-500/80 border-rose-200 dark:border-rose-500/20",
  };

  return (
    <button 
      onClick={onClick}
      disabled={disabled || isLoading}
      className={cn(
        "flex-1 flex items-center justify-center gap-2.5 px-4 py-3.5 rounded-xl bg-white/40 dark:bg-white/[0.02] border transition-all duration-300 shadow-sm relative overflow-hidden group hover:-translate-y-0.5 active:scale-[0.97] active:translate-y-0 active:shadow-inner",
        "disabled:opacity-50 disabled:cursor-not-allowed disabled:hover:translate-y-0 disabled:hover:shadow-sm disabled:active:scale-100",
        active && "bg-white/80 dark:bg-white/[0.08] border-slate-300 dark:border-white/[0.2] text-slate-900 dark:text-white shadow-[0_0_20px_rgba(255,255,255,0.1)]",
        variants[variant as keyof typeof variants],
        className
      )}
    >
      {isLoading && <motion.div layoutId="btnGlow" className="absolute inset-0 bg-current opacity-10" />}
      <Icon size={18} className={cn("relative z-10 transition-all duration-300 group-hover:drop-shadow-[0_0_8px_currentColor]", active && "drop-shadow-[0_0_8px_currentColor]")} strokeWidth={1.5} />
      {label && <span className="text-[11px] font-medium uppercase tracking-widest hidden sm:inline relative z-10">{label}</span>}
    </button>
  );
};

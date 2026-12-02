import React, { useState } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { useNavigate } from 'react-router';
import { Play, Sparkles, Zap, Brain, ChevronLeft } from 'lucide-react';
import { GlassCard, cn } from '../components/ui';
import { Difficulty } from '../types';

export function Home() {
  const [view, setView] = useState<'menu' | 'difficulty'>('menu');
  const navigate = useNavigate();

  const handleDifficultySelect = (diff: Difficulty) => {
    navigate(`/play?diff=${diff}`);
  };

  return (
    <div className="flex-1 flex flex-col items-center justify-center p-4 w-full max-w-lg mx-auto relative z-10">
      
      <AnimatePresence mode="wait">
        {view === 'menu' && (
          <motion.div
            key="menu"
            initial={{ opacity: 0, scale: 0.95, filter: 'blur(10px)' }}
            animate={{ opacity: 1, scale: 1, filter: 'blur(0px)' }}
            exit={{ opacity: 0, scale: 1.05, filter: 'blur(10px)' }}
            transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }}
            className="w-full flex flex-col items-center text-center gap-12"
          >
            {/* Title Area */}
            <div className="flex flex-col items-center">
              <motion.div
                initial={{ y: -20, opacity: 0 }}
                animate={{ y: 0, opacity: 1 }}
                transition={{ delay: 0.2, duration: 0.8 }}
                className="mb-4 text-cyan-600/50 dark:text-cyan-400/50"
              >
                <Sparkles size={32} strokeWidth={1} />
              </motion.div>
              <h1 className="text-4xl sm:text-[44px] leading-tight font-light tracking-[0.2em] text-transparent bg-clip-text bg-gradient-to-r from-cyan-600 via-slate-800 to-purple-600 dark:from-cyan-100 dark:via-white dark:to-purple-200 drop-shadow-[0_0_25px_rgba(255,255,255,0.3)]">
                CELESTIAL GRID
              </h1>
              <p className="text-xs sm:text-sm font-light tracking-[0.3em] text-indigo-500/70 dark:text-indigo-300/70 mt-4 uppercase">
                A Logic Puzzle of Stars and Moons
              </p>
            </div>

            {/* Primary CTA */}
            <motion.button
              whileHover={{ scale: 1.02, boxShadow: '0 0 40px rgba(34,211,238,0.2)' }}
              whileTap={{ scale: 0.98 }}
              onClick={() => setView('difficulty')}
              className="group relative flex items-center justify-center gap-4 px-10 py-5 rounded-full bg-white/60 dark:bg-white/[0.03] border border-white/80 dark:border-white/[0.1] backdrop-blur-md overflow-hidden transition-all duration-300 hover:bg-white/80 dark:hover:bg-white/[0.05] hover:border-cyan-400/50 dark:hover:border-cyan-500/30"
            >
              <div className="absolute inset-0 bg-gradient-to-r from-cyan-500/0 via-cyan-500/10 to-purple-500/0 opacity-0 group-hover:opacity-100 transition-opacity duration-500" />
              <Play className="text-cyan-600 dark:text-cyan-300 group-hover:text-cyan-700 dark:group-hover:text-cyan-100 transition-colors drop-shadow-[0_0_8px_rgba(34,211,238,0.5)]" size={20} fill="currentColor" />
              <span className="text-sm font-medium tracking-[0.2em] uppercase text-slate-700 dark:text-cyan-50 group-hover:text-slate-900 dark:group-hover:text-white transition-colors">
                New Game
              </span>
            </motion.button>
          </motion.div>
        )}

        {view === 'difficulty' && (
          <motion.div
            key="difficulty"
            initial={{ opacity: 0, scale: 0.95, filter: 'blur(10px)' }}
            animate={{ opacity: 1, scale: 1, filter: 'blur(0px)' }}
            exit={{ opacity: 0, scale: 0.95, filter: 'blur(10px)' }}
            transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }}
            className="w-full flex flex-col gap-6"
          >
            <div className="flex items-center justify-between mb-2">
              <button 
                onClick={() => setView('menu')}
                className="p-2 text-slate-500 dark:text-slate-400 hover:text-cyan-600 dark:hover:text-cyan-300 hover:bg-white/40 dark:hover:bg-white/5 rounded-full transition-colors flex items-center gap-2"
              >
                <ChevronLeft size={20} />
                <span className="text-[10px] uppercase tracking-widest font-medium hidden sm:block">Back</span>
              </button>
              <h2 className="text-lg font-light tracking-[0.2em] text-slate-800 dark:text-white/90 uppercase text-center absolute left-1/2 -translate-x-1/2">
                Select Difficulty
              </h2>
              <div className="w-10" /> {/* Balancer */}
            </div>

            <div className="flex flex-col gap-4">
              <DifficultyCard 
                title="Easy" 
                desc="Relaxed puzzle" 
                icon={Sparkles} 
                color="text-emerald-500 dark:text-emerald-400" 
                hoverBorder="hover:border-emerald-400/50 dark:hover:border-emerald-500/40"
                hoverBg="hover:bg-emerald-50/50 dark:hover:bg-emerald-900/10"
                onClick={() => handleDifficultySelect('easy')} 
              />
              <DifficultyCard 
                title="Medium" 
                desc="Balanced challenge" 
                icon={Zap} 
                color="text-amber-500 dark:text-amber-400" 
                hoverBorder="hover:border-amber-400/50 dark:hover:border-amber-500/40"
                hoverBg="hover:bg-amber-50/50 dark:hover:bg-amber-900/10"
                onClick={() => handleDifficultySelect('medium')} 
              />
              <DifficultyCard 
                title="Hard" 
                desc="Advanced logic" 
                icon={Brain} 
                color="text-rose-500 dark:text-rose-400" 
                hoverBorder="hover:border-rose-400/50 dark:hover:border-rose-500/40"
                hoverBg="hover:bg-rose-50/50 dark:hover:bg-rose-900/10"
                onClick={() => handleDifficultySelect('hard')} 
              />
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}

function DifficultyCard({ title, desc, icon: Icon, color, hoverBorder, hoverBg, onClick }: any) {
  return (
    <GlassCard 
      onClick={onClick}
      className={cn(
        "cursor-pointer p-6 transition-all duration-300 group hover:-translate-y-1 active:scale-[0.98]",
        hoverBorder, hoverBg
      )}
    >
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-5">
          <div className={cn("p-3 rounded-xl bg-white/60 dark:bg-white/[0.03] border border-white/60 dark:border-white/[0.05] group-hover:scale-110 transition-transform duration-300", color)}>
            <Icon size={24} strokeWidth={1.5} className="drop-shadow-[0_0_12px_currentColor]" />
          </div>
          <div className="flex flex-col text-left">
            <span className="text-sm font-medium tracking-[0.15em] uppercase text-slate-800 dark:text-white/90 group-hover:text-slate-900 dark:group-hover:text-white transition-colors">{title}</span>
            <span className="text-xs text-slate-500 font-light mt-1 tracking-wide">{desc}</span>
          </div>
        </div>
      </div>
    </GlassCard>
  );
}

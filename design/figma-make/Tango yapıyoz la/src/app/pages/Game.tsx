import React, { useState, useEffect, useMemo, useRef } from 'react';
import { Settings, Moon, Star, Volume2, Sparkles, Lightbulb, Undo2, RotateCcw, CheckCircle2, Equal, X as XIcon, MousePointerClick, Timer, Hash, ArrowRight, X } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';
import { useNavigate, useSearchParams } from 'react-router';
import { CellData, Constraint, SymbolType } from '../types';
import { GlassCard, ActionButton, cn } from '../components/ui';
import { useTheme } from '../theme';

// Mathematically valid 6x6 Takuzu/Tango Grid
const mockSolvedGrid = (): CellData[] => {
  const grid: CellData[] = [];
  const map: SymbolType[][] = [
    ['star', 'moon', 'star', 'moon', 'star', 'moon'],
    ['moon', 'star', 'moon', 'star', 'moon', 'star'],
    ['moon', 'star', 'star', 'moon', 'star', 'moon'],
    ['star', 'moon', 'moon', 'star', 'moon', 'star'],
    ['star', 'moon', 'star', 'moon', 'moon', 'star'],
    ['moon', 'star', 'moon', 'star', 'star', 'moon']
  ];
  for (let r = 0; r < 6; r++) {
    for (let c = 0; c < 6; c++) {
      grid.push({ id: `r${r}-c${c}`, row: r, col: c, value: map[r][c], isFixed: false });
    }
  }
  return grid;
};

const generateInitialGrid = (): CellData[] => {
  const solved = mockSolvedGrid();
  const grid: CellData[] = [];
  for (let r = 0; r < 6; r++) {
    for (let c = 0; c < 6; c++) {
      let value: SymbolType = 'empty';
      let isFixed = false;
      if (r === 0 && c === 1) { value = 'moon'; isFixed = true; }
      if (r === 1 && c === 4) { value = 'moon'; isFixed = true; }
      if (r === 2 && c === 2) { value = 'star'; isFixed = true; }
      if (r === 4 && c === 3) { value = 'moon'; isFixed = true; }
      if (r === 5 && c === 0) { value = 'moon'; isFixed = true; }
      grid.push({ id: `r${r}-c${c}`, row: r, col: c, value, isFixed });
    }
  }
  return grid;
};

const cloneGrid = (g: CellData[]) => g.map(c => ({ ...c }));

// Pure validator — returns counts of rule-violating cells/constraints for any grid snapshot.
// Used both by the live useMemo and by the click handler to classify a move as valid/invalid SFX.
function evaluateGrid(grid: CellData[], constraints: Constraint[]) {
  const invalidCells = new Set<string>();
  const invalidConstraints = new Set<string>();
  const satisfiedConstraints = new Set<string>();
  const getCell = (r: number, c: number) => grid.find(cell => cell.row === r && cell.col === c);

  for (let i = 0; i < 6; i++) {
    const rowCells = grid.filter(c => c.row === i).sort((a, b) => a.col - b.col);
    const colCells = grid.filter(c => c.col === i).sort((a, b) => a.row - b.row);

    if (rowCells.filter(c => c.value === 'star').length > 3) rowCells.filter(c => c.value === 'star').forEach(c => invalidCells.add(c.id));
    if (rowCells.filter(c => c.value === 'moon').length > 3) rowCells.filter(c => c.value === 'moon').forEach(c => invalidCells.add(c.id));
    if (colCells.filter(c => c.value === 'star').length > 3) colCells.filter(c => c.value === 'star').forEach(c => invalidCells.add(c.id));
    if (colCells.filter(c => c.value === 'moon').length > 3) colCells.filter(c => c.value === 'moon').forEach(c => invalidCells.add(c.id));

    for (let j = 0; j <= 3; j++) {
      if (rowCells[j].value !== 'empty' && rowCells[j].value === rowCells[j+1].value && rowCells[j].value === rowCells[j+2].value) {
        invalidCells.add(rowCells[j].id); invalidCells.add(rowCells[j+1].id); invalidCells.add(rowCells[j+2].id);
      }
      if (colCells[j].value !== 'empty' && colCells[j].value === colCells[j+1].value && colCells[j].value === colCells[j+2].value) {
        invalidCells.add(colCells[j].id); invalidCells.add(colCells[j+1].id); invalidCells.add(colCells[j+2].id);
      }
    }
  }

  constraints.forEach(c => {
    const cell1 = getCell(c.row, c.col);
    const cell2 = c.direction === 'horizontal' ? getCell(c.row, c.col + 1) : getCell(c.row + 1, c.col);
    if (!cell1 || !cell2) return;
    if (cell1.value !== 'empty' && cell2.value !== 'empty') {
      const isEqual = cell1.value === cell2.value;
      if (c.type === 'equal') {
        if (!isEqual) { invalidConstraints.add(c.id); invalidCells.add(cell1.id); invalidCells.add(cell2.id); }
        else satisfiedConstraints.add(c.id);
      } else {
        if (isEqual) { invalidConstraints.add(c.id); invalidCells.add(cell1.id); invalidCells.add(cell2.id); }
        else satisfiedConstraints.add(c.id);
      }
    }
  });

  return { invalidCells, invalidConstraints, satisfiedConstraints };
}

const initialConstraints: Constraint[] = [
  { id: 'h-2-1', row: 2, col: 1, direction: 'horizontal', type: 'equal' },
  { id: 'h-3-1', row: 3, col: 1, direction: 'horizontal', type: 'equal' },
  { id: 'h-4-3', row: 4, col: 3, direction: 'horizontal', type: 'equal' },
  { id: 'h-5-3', row: 5, col: 3, direction: 'horizontal', type: 'equal' },
  { id: 'h-0-2', row: 0, col: 2, direction: 'horizontal', type: 'different' },
  { id: 'v-3-0', row: 3, col: 0, direction: 'vertical', type: 'equal' },
  { id: 'v-1-1', row: 1, col: 1, direction: 'vertical', type: 'equal' },
  { id: 'v-4-4', row: 4, col: 4, direction: 'vertical', type: 'different' },
  { id: 'v-1-5', row: 1, col: 5, direction: 'vertical', type: 'different' },
];

export function Game() {
  const [searchParams] = useSearchParams();
  const difficulty = searchParams.get('diff') || 'medium';
  const navigate = useNavigate();
  const { theme, toggleTheme } = useTheme();

  const [grid, setGrid] = useState<CellData[]>(generateInitialGrid());
  const [moves, setMoves] = useState(0);
  
  // Strict immutable snapshot stack
  const [history, setHistory] = useState<CellData[][]>([]);
  
  const [timePassed, setTimePassed] = useState(0);
  const [hintsUsed, setHintsUsed] = useState(0);
  
  const [showVictory, setShowVictory] = useState(false);
  const [victoryType, setVictoryType] = useState<'manual' | 'auto' | null>(null);
  
  const [isSolving, setIsSolving] = useState(false);
  const [hintingCell, setHintingCell] = useState<number | null>(null);
  
  const [isSettingsOpen, setIsSettingsOpen] = useState(false);
  
  // Music defaults to near-silent so the slider is verifiable without distracting from puzzle focus.
  const [volume, setVolume] = useState(3);
  const [sfxVolume, setSfxVolume] = useState(55);

  // ---------- Placeholder audio system (Web Audio API) ----------
  // Lightweight synthesized stand-ins so the volume sliders are immediately verifiable.
  // Replace with real assets later by swapping the oscillator/buffer sources.
  const audioCtxRef = useRef<AudioContext | null>(null);
  const musicGainRef = useRef<GainNode | null>(null);
  const sfxGainRef = useRef<GainNode | null>(null);
  const musicStartedRef = useRef(false);

  const ensureAudio = () => {
    if (audioCtxRef.current) return audioCtxRef.current;
    const Ctx = (window.AudioContext || (window as any).webkitAudioContext) as typeof AudioContext;
    if (!Ctx) return null;
    const ctx = new Ctx();
    audioCtxRef.current = ctx;

    const musicGain = ctx.createGain();
    musicGain.gain.value = (volume / 100) * 0.05; // ambient barely audible — concentration first
    musicGain.connect(ctx.destination);
    musicGainRef.current = musicGain;

    const sfxGain = ctx.createGain();
    sfxGain.gain.value = (sfxVolume / 100) * 0.6;
    sfxGain.connect(ctx.destination);
    sfxGainRef.current = sfxGain;
    return ctx;
  };

  const startMusic = () => {
    const ctx = ensureAudio();
    if (!ctx || musicStartedRef.current || !musicGainRef.current) return;
    musicStartedRef.current = true;
    // Soft celestial drone: two detuned sine oscillators with slow LFO
    const o1 = ctx.createOscillator(); o1.type = 'sine'; o1.frequency.value = 110;
    const o2 = ctx.createOscillator(); o2.type = 'sine'; o2.frequency.value = 164.81;
    const o3 = ctx.createOscillator(); o3.type = 'sine'; o3.frequency.value = 220;
    const mix = ctx.createGain(); mix.gain.value = 0.5;
    const lfo = ctx.createOscillator(); lfo.frequency.value = 0.08;
    const lfoGain = ctx.createGain(); lfoGain.gain.value = 0.2;
    lfo.connect(lfoGain); lfoGain.connect(mix.gain);
    o1.connect(mix); o2.connect(mix); o3.connect(mix);
    mix.connect(musicGainRef.current);
    o1.start(); o2.start(); o3.start(); lfo.start();
  };

  const playSfx = (freq: number, duration = 0.08, type: OscillatorType = 'sine') => {
    const ctx = ensureAudio();
    if (!ctx || !sfxGainRef.current) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const env = ctx.createGain();
    osc.type = type;
    osc.frequency.setValueAtTime(freq, now);
    env.gain.setValueAtTime(0, now);
    env.gain.linearRampToValueAtTime(1, now + 0.005);
    env.gain.exponentialRampToValueAtTime(0.0001, now + duration);
    osc.connect(env); env.connect(sfxGainRef.current);
    osc.start(now); osc.stop(now + duration + 0.02);
  };

  // Crisp, satisfying tactile click — two-tone short sine ping.
  const playValidSfx = () => {
    playSfx(1320, 0.045, 'sine');
    setTimeout(() => playSfx(1760, 0.05, 'sine'), 22);
  };

  // Low, dull thud — short low-frequency triangle with quick decay. Communicates "wrong"
  // without sharpness or punishment.
  const playInvalidSfx = () => {
    const ctx = ensureAudio();
    if (!ctx || !sfxGainRef.current) return;
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    const env = ctx.createGain();
    osc.type = 'triangle';
    osc.frequency.setValueAtTime(180, now);
    osc.frequency.exponentialRampToValueAtTime(95, now + 0.18);
    env.gain.setValueAtTime(0, now);
    env.gain.linearRampToValueAtTime(0.8, now + 0.01);
    env.gain.exponentialRampToValueAtTime(0.0001, now + 0.22);
    osc.connect(env); env.connect(sfxGainRef.current);
    osc.start(now); osc.stop(now + 0.25);
  };

  const playUiClick = () => playSfx(720, 0.04, 'sine');

  // Live-sync sliders to gain nodes — no audio restart, no perceptible lag.
  useEffect(() => {
    if (musicGainRef.current && audioCtxRef.current) {
      musicGainRef.current.gain.setTargetAtTime((volume / 100) * 0.05, audioCtxRef.current.currentTime, 0.02);
    }
  }, [volume]);
  useEffect(() => {
    if (sfxGainRef.current && audioCtxRef.current) {
      sfxGainRef.current.gain.setTargetAtTime((sfxVolume / 100) * 0.6, audioCtxRef.current.currentTime, 0.02);
    }
  }, [sfxVolume]);

  // Kick the music on first user interaction (browser autoplay policy).
  useEffect(() => {
    const kick = () => { startMusic(); window.removeEventListener('pointerdown', kick); window.removeEventListener('keydown', kick); };
    window.addEventListener('pointerdown', kick);
    window.addEventListener('keydown', kick);
    return () => { window.removeEventListener('pointerdown', kick); window.removeEventListener('keydown', kick); };
  }, []);

  useEffect(() => {
    if (showVictory || isSettingsOpen) return;
    const timer = setInterval(() => setTimePassed(t => t + 1), 1000);
    return () => clearInterval(timer);
  }, [showVictory, isSettingsOpen]);

  useEffect(() => {
    const handleEsc = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setIsSettingsOpen(false);
    };
    window.addEventListener('keydown', handleEsc);
    return () => window.removeEventListener('keydown', handleEsc);
  }, []);

  const formatTime = (seconds: number) => {
    const m = Math.floor(seconds / 60).toString().padStart(2, '0');
    const s = (seconds % 60).toString().padStart(2, '0');
    return `${m}:${s}`;
  };

  const { invalidCells, invalidConstraints, satisfiedConstraints, isGridFull } = useMemo(() => {
    const isGridFull = grid.every(c => c.value !== 'empty');
    return { ...evaluateGrid(grid, initialConstraints), isGridFull };
  }, [grid]);

  useEffect(() => {
    if (isGridFull && invalidCells.size === 0 && invalidConstraints.size === 0 && !showVictory && !isSolving) {
      setVictoryType('manual');
      // Victory chime
      playSfx(660, 0.15); setTimeout(() => playSfx(880, 0.18), 120); setTimeout(() => playSfx(1320, 0.25), 260);
      setTimeout(() => setShowVictory(true), 600);
    }
  }, [isGridFull, invalidCells.size, invalidConstraints.size, showVictory, isSolving]);

  const handleCellClick = (index: number, e: React.MouseEvent) => {
    e.preventDefault();
    if (showVictory || isSolving || hintingCell !== null) return;
    
    const cell = grid[index];
    if (cell.isFixed) return;

    const isRightClick = e.type === 'contextmenu' || e.button === 2;
    const newGrid = cloneGrid(grid);
    let nextValue: SymbolType = 'empty';

    if (isRightClick) {
      if (cell.value === 'empty') nextValue = 'moon';
      else if (cell.value === 'moon') nextValue = 'star';
      else if (cell.value === 'star') nextValue = 'empty';
    } else {
      if (cell.value === 'empty') nextValue = 'star';
      else if (cell.value === 'star') nextValue = 'moon';
      else if (cell.value === 'moon') nextValue = 'empty';
    }

    setHistory(h => [...h, cloneGrid(grid)]); // Push full deep copy
    newGrid[index].value = nextValue;
    setGrid(newGrid);
    setMoves(m => m + 1);

    // Classify the resulting board: did this move create/contribute to a violation
    // affecting THIS cell (or one of its adjacent constraints)? Soft positive vs dull negative.
    const { invalidCells: nextInvalid } = evaluateGrid(newGrid, initialConstraints);
    if (nextInvalid.has(newGrid[index].id)) playInvalidSfx();
    else playValidSfx();
  };

  const handleUndo = () => {
    if (history.length === 0 || showVictory || isSolving) return;
    
    const prevGridSnapshot = history[history.length - 1];
    setHistory(h => h.slice(0, -1)); // Pop latest
    
    setGrid(prevGridSnapshot); // Restore immutable snapshot perfectly
    setMoves(m => Math.max(0, m - 1));
  };

  const handleReset = () => {
    setGrid(generateInitialGrid());
    setMoves(0);
    setHistory([]);
    setTimePassed(0);
    setHintsUsed(0);
    setShowVictory(false);
    setVictoryType(null);
  };

  const handleSolveClick = () => {
    if (isSolving || showVictory) return;
    setIsSolving(true);
    const solved = mockSolvedGrid();
    
    const targetIndices = grid.map((c, i) => c.isFixed ? -1 : i).filter(i => i !== -1 && grid[i].value !== solved[i].value);
    
    if (targetIndices.length === 0) {
       setIsSolving(false);
       return;
    }

    targetIndices.forEach((targetIndex, i) => {
      setTimeout(() => {
        setGrid(prev => {
          const next = cloneGrid(prev);
          next[targetIndex].value = solved[targetIndex].value;
          return next;
        });
        if (i === targetIndices.length - 1) {
          setTimeout(() => {
            setIsSolving(false);
            setVictoryType('auto');
            setShowVictory(true);
          }, 500); 
        }
      }, i * 60); 
    });
  };

  const handleHint = () => {
    if (showVictory || isSolving || hintingCell !== null) return;
    const solved = mockSolvedGrid();
    const available = grid.map((c, i) => ({c, i})).filter(({c}) => c.value === 'empty');
    if (available.length === 0) return;
    
    const target = available[Math.floor(Math.random() * available.length)].i;
    setHintingCell(target);
    setHintsUsed(h => h + 1);
    
    const snapshot = cloneGrid(grid);
    
    setTimeout(() => {
       setHistory(h => [...h, snapshot]); // Capture state properly
       setGrid(g => {
          const next = cloneGrid(g);
          next[target].value = solved[target].value;
          return next;
       });
       setHintingCell(null);
    }, 800); 
  };

  const returnToMenu = () => {
    handleReset();
    navigate('/');
  };

  const renderConstraint = (c: Constraint, className: string) => {
    const isError = invalidConstraints.has(c.id);
    const isSatisfied = satisfiedConstraints.has(c.id);

    return (
      <motion.div
        key={c.id}
        animate={isError ? { scale: [1, 1.1, 1], boxShadow: ["0 0 0px rgba(239,68,68,0)", "0 0 15px rgba(239,68,68,0.6)", "0 0 0px rgba(239,68,68,0)"] } : {}}
        transition={{ repeat: Infinity, duration: 1.5 }}
        className={cn(
          // z-40: constraint badges are PROTECTED UI — must sit above every cell state
          // (hover, hint, error) and never be obscured. Pair with cell-state effects that
          // stay strictly inset so badges read cleanly under all conditions.
          "absolute w-6 h-6 rounded-full flex items-center justify-center z-40 transition-all duration-300 pointer-events-none",
          className,
          !isError && !isSatisfied && "bg-white dark:bg-[#111322] border-[1.5px] border-slate-400 dark:border-white/10 text-slate-700 dark:text-white/30 shadow-[0_2px_6px_rgba(31,41,55,0.18)] dark:shadow-[0_2px_8px_rgba(0,0,0,0.8)]",
          isSatisfied && "bg-emerald-50 dark:bg-emerald-950/80 border-[1.5px] border-emerald-500 dark:border-emerald-500/50 text-emerald-700 dark:text-emerald-400 shadow-[0_2px_8px_rgba(16,122,87,0.25)] dark:shadow-[0_0_12px_rgba(52,211,153,0.3)]",
          isError && "bg-rose-50 dark:bg-red-950/90 border-[1.5px] border-rose-500 dark:border-red-500/80 text-rose-700 dark:text-red-400 shadow-[0_2px_10px_rgba(178,58,72,0.35)] dark:shadow-[0_0_12px_rgba(239,68,68,0.4)]"
        )}
      >
        {c.type === 'equal' ? <Equal size={14} strokeWidth={3} /> : <XIcon size={14} strokeWidth={3} />}
      </motion.div>
    );
  };

  return (
    <motion.div 
      initial={{ opacity: 0, scale: 0.98 }}
      animate={{ opacity: 1, scale: 1 }}
      exit={{ opacity: 0, scale: 1.02 }}
      transition={{ duration: 0.5 }}
      className="flex flex-col items-center p-4 sm:p-8 w-full relative z-10 min-h-screen"
    >
      {/* HEADER */}
      <header className="w-full max-w-2xl flex items-start justify-between mb-8 z-10 pt-4">
        <div className="flex-1"></div>
        <div className="flex-1 flex flex-col items-center text-center">
          <h1 className="text-3xl sm:text-[34px] font-light tracking-[0.2em] text-transparent bg-clip-text bg-gradient-to-r from-cyan-600 via-slate-800 to-purple-600 dark:from-cyan-100 dark:via-white dark:to-purple-200 drop-shadow-[0_0_15px_rgba(0,0,0,0.1)] dark:drop-shadow-[0_0_15px_rgba(255,255,255,0.4)] whitespace-nowrap">
            CELESTIAL GRID
          </h1>
          <p className="text-[11px] sm:text-xs font-light tracking-widest text-indigo-500/80 dark:text-indigo-300/80 mt-3 uppercase">
            A Logic Puzzle of Stars and Moons
          </p>
        </div>
        <div className="flex-1 flex justify-end gap-3 sm:gap-4 text-slate-500 dark:text-slate-400">
          <button 
            onClick={() => setIsSettingsOpen(true)}
            className="hover:text-cyan-600 dark:hover:text-cyan-300 transition-colors p-2 hover:bg-white/40 dark:hover:bg-white/5 rounded-full backdrop-blur-sm"
          >
            <Settings size={18} strokeWidth={1.5} />
          </button>
        </div>
      </header>

      {/* STATUS BAR */}
      <div className="w-full max-w-md flex justify-center gap-4 sm:gap-6 mb-10 text-sm font-medium tracking-wide z-10">
        <GlassCard className="px-5 py-2.5 flex items-center gap-3 rounded-full">
          <span className="text-slate-500 text-xs uppercase tracking-wider">Time</span>
          <span className="text-cyan-600 dark:text-cyan-100 font-['Space_Mono',monospace]">{formatTime(timePassed)}</span>
        </GlassCard>
        <GlassCard className="px-5 py-2.5 flex items-center gap-3 rounded-full">
          <span className="text-slate-500 text-xs uppercase tracking-wider">Moves</span>
          <span className="text-purple-600 dark:text-purple-200 font-['Space_Mono',monospace]">{moves}</span>
        </GlassCard>
        <GlassCard className="hidden sm:flex px-5 py-2.5 items-center gap-3 rounded-full">
          <span className="text-slate-500 text-xs uppercase tracking-wider">Level</span>
          <span className="text-amber-600 dark:text-amber-100/90 font-['Space_Mono',monospace] capitalize">{difficulty}</span>
        </GlassCard>
      </div>

      {/* MAIN GRID */}
      <div className="relative mb-12 w-full max-w-[440px] aspect-square rounded-3xl bg-white/95 dark:bg-[#0B0D1C]/60 p-4 sm:p-5 border border-white dark:border-white/[0.08] shadow-[0_1px_2px_rgba(31,41,55,0.04),0_8px_24px_-6px_rgba(31,41,55,0.12),0_28px_60px_-12px_rgba(31,41,55,0.18)] dark:shadow-[0_0_40px_rgba(0,0,0,0.5),inset_0_0_20px_rgba(255,255,255,0.02)] backdrop-blur-2xl z-10">
        <div className="w-full h-full grid grid-cols-6 grid-rows-6 gap-0 border-l border-t border-slate-400/70 dark:border-slate-700/60 rounded-sm relative">
          {grid.map((cell, index) => {
            const hConstraint = initialConstraints.find(c => c.direction === 'horizontal' && c.row === cell.row && c.col === cell.col);
            const vConstraint = initialConstraints.find(c => c.direction === 'vertical' && c.row === cell.row && c.col === cell.col);
            const isError = invalidCells.has(cell.id);
            const isHinting = hintingCell === index;

            return (
              <div 
                key={cell.id} 
                onClick={(e) => handleCellClick(index, e)}
                onContextMenu={(e) => handleCellClick(index, e)}
                className={cn(
                  // All cell-state effects use inset shadows / bg-colors only, so they are
                  // intrinsically clipped to the cell box — no overflow-hidden needed, which
                  // would otherwise clip the constraint badges (positioned at -right/-bottom).
                  "relative border-r border-b flex items-center justify-center transition-all duration-300",
                  cell.isFixed ? "bg-slate-100/70 dark:bg-white/[0.02] cursor-default" : "cursor-pointer hover:bg-slate-50 dark:hover:bg-white/[0.05] active:bg-slate-100 dark:active:bg-white/[0.08]",
                  // Error: inset-only glow, no z-jump — badges (z-40) must stay above.
                  isError ? "bg-rose-50 dark:bg-red-950/30 shadow-[inset_0_0_0_2px_rgba(178,58,72,0.55),inset_0_0_20px_rgba(178,58,72,0.18)] dark:shadow-[inset_0_0_0_2px_rgba(239,68,68,0.55),inset_0_0_20px_rgba(239,68,68,0.2)]" : "border-slate-400/70 dark:border-slate-700/60",
                  cell.value !== 'empty' && !cell.isFixed && !isError && "shadow-[inset_0_0_18px_rgba(31,41,55,0.04)] dark:shadow-[inset_0_0_20px_rgba(0,0,0,0.3)]",
                  // Hint: contained inset pulse only — no external glow, no scale (so it can't bleed past cell).
                  isHinting && "bg-amber-100 dark:bg-[#F2C94C]/20 shadow-[inset_0_0_0_2px_rgba(245,158,11,0.6),inset_0_0_24px_rgba(245,158,11,0.3)] dark:shadow-[inset_0_0_0_2px_rgba(242,201,76,0.7),inset_0_0_24px_rgba(242,201,76,0.45)]"
                )}
              >
                <AnimatePresence mode="popLayout">
                  {cell.value !== 'empty' && (
                    <motion.div
                      key={cell.value}
                      initial={{ scale: 0.5, opacity: 0, rotate: cell.value === 'star' ? -45 : 45 }}
                      animate={{ scale: 1, opacity: 1, rotate: 0, x: isError ? [-2, 2, -2, 2, 0] : 0 }}
                      exit={{ scale: 0.5, opacity: 0, rotate: cell.value === 'star' ? 45 : -45 }}
                      transition={{ type: "spring", stiffness: 300, damping: 20, x: { duration: 0.4 } }}
                      className={cn(
                        "drop-shadow-[0_0_12px_currentColor]",
                        cell.value === 'star' ? "text-amber-500 dark:text-[#F2C94C]" : "text-indigo-500 dark:text-[#B692F6]",
                        cell.isFixed && "opacity-80"
                      )}
                    >
                      {cell.value === 'star' ? (
                        <Star size={cell.isFixed ? 24 : 32} fill={cell.isFixed ? "transparent" : "currentColor"} strokeWidth={cell.isFixed ? 1.5 : 2} />
                      ) : (
                        <Moon size={cell.isFixed ? 24 : 32} fill={cell.isFixed ? "transparent" : "currentColor"} strokeWidth={cell.isFixed ? 1.5 : 2} />
                      )}
                    </motion.div>
                  )}
                </AnimatePresence>
                {hConstraint && renderConstraint(hConstraint, "top-1/2 -right-[12px] -translate-y-1/2")}
                {vConstraint && renderConstraint(vConstraint, "-bottom-[12px] left-1/2 -translate-x-1/2")}
              </div>
            );
          })}
        </div>

        {/* VICTORY OVERLAY */}
        <AnimatePresence>
          {showVictory && (
            <motion.div 
              initial={{ opacity: 0, backdropFilter: 'blur(0px)' }}
              animate={{ opacity: 1, backdropFilter: 'blur(12px)' }}
              exit={{ opacity: 0, backdropFilter: 'blur(0px)' }}
              transition={{ duration: 0.6 }}
              className={cn(
                "absolute inset-0 z-50 rounded-2xl flex flex-col items-center justify-center p-6 text-center border shadow-[0_0_50px_rgba(34,211,238,0.2)] overflow-hidden",
                theme === 'dark' ? "bg-[#030408]/60 border-white/10" : "bg-white/60 border-white/60"
              )}
            >
              <div className={cn("absolute top-1/4 left-1/4 w-32 h-32 blur-[60px] rounded-full pointer-events-none", victoryType === 'auto' ? "bg-slate-500/20" : "bg-cyan-500/20")} />
              <div className={cn("absolute bottom-1/4 right-1/4 w-32 h-32 blur-[60px] rounded-full pointer-events-none", victoryType === 'auto' ? "bg-slate-400/20" : "bg-purple-500/20")} />

              <motion.div
                initial={{ y: 20, scale: 0.9, opacity: 0 }}
                animate={{ y: 0, scale: 1, opacity: 1 }}
                transition={{ delay: 0.2, type: "spring", stiffness: 200, damping: 20 }}
                className="relative z-10 w-full"
              >
                <div className="flex justify-center mb-4">
                  {victoryType === 'manual' ? (
                    <motion.div animate={{ rotate: 360 }} transition={{ duration: 20, repeat: Infinity, ease: "linear" }}>
                      <Star size={40} className="text-amber-500 dark:text-[#F2C94C] drop-shadow-[0_0_15px_currentColor]" fill="currentColor" />
                    </motion.div>
                  ) : (
                    <motion.div animate={{ rotate: 180 }} transition={{ duration: 30, repeat: Infinity, ease: "linear" }}>
                      <Settings size={40} className="text-slate-400 drop-shadow-[0_0_15px_currentColor]" />
                    </motion.div>
                  )}
                </div>
                
                <h2 className="text-3xl font-light tracking-[0.15em] text-transparent bg-clip-text bg-gradient-to-b from-slate-600 to-slate-400 dark:from-white dark:to-slate-400 mb-2 uppercase">
                  {victoryType === 'manual' ? "Puzzle Solved" : "Auto-Solved"}
                </h2>
                {victoryType === 'auto' && (
                  <span className="inline-block px-3 py-1 bg-slate-200 dark:bg-white/10 text-slate-500 dark:text-slate-300 rounded-full text-[9px] uppercase tracking-widest mb-6 border border-slate-300 dark:border-white/10">Assisted Completion</span>
                )}
                {victoryType === 'manual' && <div className="h-4 mb-4" />}

                <div className="flex flex-col gap-3 w-full max-w-[240px] mx-auto mb-8">
                  <div className="flex justify-between items-center bg-white/40 dark:bg-white/[0.05] rounded-lg px-4 py-2 border border-white/60 dark:border-white/[0.05]">
                    <span className="flex items-center gap-2 text-xs text-slate-500 dark:text-slate-400 uppercase tracking-widest"><Timer size={14} /> Time</span>
                    <span className="text-cyan-600 dark:text-cyan-200 font-['Space_Mono']">{formatTime(timePassed)}</span>
                  </div>
                  <div className="flex justify-between items-center bg-white/40 dark:bg-white/[0.05] rounded-lg px-4 py-2 border border-white/60 dark:border-white/[0.05]">
                    <span className="flex items-center gap-2 text-xs text-slate-500 dark:text-slate-400 uppercase tracking-widest"><Hash size={14} /> Moves</span>
                    <span className="text-purple-600 dark:text-purple-200 font-['Space_Mono']">{moves}</span>
                  </div>
                  <div className="flex justify-between items-center bg-white/40 dark:bg-white/[0.05] rounded-lg px-4 py-2 border border-white/60 dark:border-white/[0.05]">
                    <span className="flex items-center gap-2 text-xs text-slate-500 dark:text-slate-400 uppercase tracking-widest"><Lightbulb size={14} /> Hints</span>
                    <span className="text-amber-600 dark:text-amber-200 font-['Space_Mono']">{hintsUsed}</span>
                  </div>
                </div>

                <div className="flex flex-col gap-3 w-full max-w-[240px] mx-auto">
                  <button 
                    onClick={handleReset}
                    className="w-full py-3.5 rounded-xl bg-white/60 dark:bg-white/[0.05] border border-white/80 dark:border-white/[0.1] hover:bg-cyan-100 dark:hover:bg-cyan-900/40 hover:border-cyan-300 dark:hover:border-cyan-500/50 hover:text-cyan-700 dark:hover:text-cyan-200 text-slate-700 dark:text-white text-sm font-medium tracking-[0.15em] uppercase transition-all shadow-[0_0_20px_rgba(0,0,0,0.05)] dark:shadow-[0_0_20px_rgba(0,0,0,0.5)] group"
                  >
                    Play Again
                  </button>
                  <button 
                    onClick={returnToMenu}
                    className="w-full py-3 rounded-xl hover:bg-white/60 dark:hover:bg-white/[0.05] text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-white text-xs font-medium tracking-[0.15em] uppercase transition-all"
                  >
                    Main Menu
                  </button>
                </div>
              </motion.div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>

      {/* MOUSE CONTROLS LEGEND */}
      <div className="flex gap-4 mb-10 w-full max-w-[460px] z-10 flex-col sm:flex-row">
        <GlassCard className="flex-1 p-3.5 flex items-center gap-4">
          <div className="p-2.5 bg-white/40 dark:bg-white/[0.03] rounded-xl border border-white/60 dark:border-white/[0.05]">
             <MousePointerClick className="text-cyan-500 dark:text-cyan-400" size={20} />
          </div>
          <div className="flex flex-col text-left">
             <span className="text-[9px] uppercase tracking-widest text-slate-500 dark:text-slate-400 mb-1">Left Click</span>
             <div className="flex items-center gap-1.5 text-xs font-medium text-slate-600 dark:text-slate-300">
               <Star size={12} className="text-amber-500 dark:text-[#F2C94C]" fill="currentColor" /> <span className="text-slate-400 dark:text-slate-600">→</span> <Moon size={12} className="text-indigo-500 dark:text-[#B692F6]" fill="currentColor" /> <span className="text-slate-400 dark:text-slate-600">→</span> <span className="w-2.5 h-2.5 rounded-[3px] border-[1.5px] border-slate-400 dark:border-slate-600 inline-block" />
             </div>
          </div>
        </GlassCard>

        <GlassCard className="flex-1 p-3.5 flex items-center gap-4">
          <div className="p-2.5 bg-white/40 dark:bg-white/[0.03] rounded-xl border border-white/60 dark:border-white/[0.05]">
             <MousePointerClick className="text-purple-500 dark:text-purple-400 transform scale-x-[-1]" size={20} />
          </div>
          <div className="flex flex-col text-left">
             <span className="text-[9px] uppercase tracking-widest text-slate-500 dark:text-slate-400 mb-1">Right Click</span>
             <div className="flex items-center gap-1.5 text-xs font-medium text-slate-600 dark:text-slate-300">
               <Moon size={12} className="text-indigo-500 dark:text-[#B692F6]" fill="currentColor" /> <span className="text-slate-400 dark:text-slate-600">→</span> <Star size={12} className="text-amber-500 dark:text-[#F2C94C]" fill="currentColor" /> <span className="text-slate-400 dark:text-slate-600">→</span> <span className="w-2.5 h-2.5 rounded-[3px] border-[1.5px] border-slate-400 dark:border-slate-600 inline-block" />
             </div>
          </div>
        </GlassCard>
      </div>

      {/* CONTROL PANEL */}
      <div className="flex gap-2 sm:gap-4 w-full max-w-[460px] justify-center z-10">
        <ActionButton icon={Lightbulb} label="Hint" variant="primary" onClick={() => { playUiClick(); handleHint(); }} disabled={showVictory || isGridFull || hintingCell !== null} />
        <ActionButton icon={Undo2} label="Undo" onClick={() => { playUiClick(); handleUndo(); }} disabled={showVictory || history.length === 0} />
        <ActionButton icon={RotateCcw} label="Reset" onClick={() => { playUiClick(); handleReset(); }} variant="danger" disabled={showVictory} />
        <ActionButton icon={CheckCircle2} label="Solve" onClick={() => { playUiClick(); handleSolveClick(); }} variant="success" isLoading={isSolving} disabled={showVictory} />
      </div>

      {/* SETTINGS MODAL */}
      <AnimatePresence>
        {isSettingsOpen && (
          <motion.div 
            initial={{ opacity: 0 }} 
            animate={{ opacity: 1 }} 
            exit={{ opacity: 0 }}
            transition={{ duration: 0.3 }}
            className="fixed inset-0 z-50 bg-white/20 dark:bg-[#030408]/60 backdrop-blur-md flex items-center justify-center p-4"
            onClick={() => setIsSettingsOpen(false)}
          >
            <motion.div 
              initial={{ scale: 0.95, y: 15, opacity: 0 }} 
              animate={{ scale: 1, y: 0, opacity: 1 }} 
              exit={{ scale: 0.95, y: 10, opacity: 0 }}
              transition={{ type: "spring", stiffness: 350, damping: 25 }}
              onClick={e => e.stopPropagation()}
              className="w-full max-w-sm bg-white/90 dark:bg-[#0B0D1C]/90 border border-white dark:border-white/10 rounded-[24px] p-6 shadow-[0_0_50px_rgba(0,0,0,0.1)] dark:shadow-[0_0_50px_rgba(0,0,0,0.5)] relative overflow-hidden backdrop-blur-2xl"
            >
              <div className="absolute top-[-20%] right-[-20%] w-40 h-40 bg-cyan-300/30 dark:bg-cyan-500/10 blur-[50px] rounded-full pointer-events-none" />
              
              <div className="flex items-center justify-between mb-6 relative z-10">
                <h3 className="text-lg font-light tracking-[0.2em] text-slate-800 dark:text-white uppercase">Settings</h3>
                <button 
                  onClick={() => setIsSettingsOpen(false)}
                  className="p-2 text-slate-400 hover:text-slate-800 dark:hover:text-white hover:bg-slate-200/50 dark:hover:bg-white/10 rounded-full transition-colors"
                >
                  <X size={20} strokeWidth={1.5} />
                </button>
              </div>

              <div className="flex flex-col gap-2 mb-8 relative z-10">
                <CustomSlider label="Music Volume" value={volume} onChange={setVolume} />
                <CustomSlider label="SFX Volume" value={sfxVolume} onChange={setSfxVolume} />
                <div className="h-px w-full bg-slate-200 dark:bg-white/[0.05] my-4" />
                <ToggleRow label="Dark Theme" checked={theme === 'dark'} onChange={toggleTheme} />
              </div>

              <button 
                onClick={returnToMenu}
                className="w-full py-4 rounded-xl bg-rose-50 dark:bg-rose-500/[0.08] border border-rose-200 dark:border-rose-500/20 hover:bg-rose-100 dark:hover:bg-rose-500/[0.15] hover:border-rose-300 dark:hover:border-rose-500/40 text-rose-600 dark:text-rose-300 hover:text-rose-700 dark:hover:text-rose-200 text-xs font-medium tracking-[0.15em] uppercase transition-all flex items-center justify-center gap-2 group relative z-10 shadow-sm"
              >
                <span>Return to Main Menu</span>
                <ArrowRight size={14} className="group-hover:translate-x-1 transition-transform" />
              </button>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>

    </motion.div>
  );
}

function ToggleRow({ label, checked, onChange }: { label: string, checked: boolean, onChange: (v: boolean) => void }) {
  return (
    <div className="flex items-center justify-between py-2 mt-2">
      <span className="text-xs font-medium tracking-widest uppercase text-slate-500 dark:text-slate-400">{label}</span>
      <button
        onClick={() => onChange(!checked)}
        className={cn("w-11 h-6 rounded-full p-1 transition-colors duration-300 flex items-center outline-none", checked ? "bg-cyan-200 dark:bg-cyan-500/40 border border-cyan-300 dark:border-cyan-500/50 shadow-[inset_0_0_10px_rgba(34,211,238,0.2)]" : "bg-slate-200 dark:bg-white/[0.05] border border-slate-300 dark:border-white/[0.1]")}
      >
        <motion.div
          layout
          initial={false}
          className={cn("w-4 h-4 rounded-full shadow-md", checked ? "bg-cyan-600 dark:bg-cyan-100" : "bg-slate-400 dark:bg-slate-500")}
          animate={{ x: checked ? 20 : 0 }}
          transition={{ type: "spring", stiffness: 500, damping: 30 }}
        />
      </button>
    </div>
  );
}

function CustomSlider({ label, value, onChange }: { label: string, value: number, onChange: (v: number) => void }) {
  const containerRef = useRef<HTMLDivElement>(null);

  const updateValueFromEvent = (clientX: number) => {
    if (!containerRef.current) return;
    const rect = containerRef.current.getBoundingClientRect();
    let percent = (clientX - rect.left) / rect.width;
    percent = Math.max(0, Math.min(1, percent));
    onChange(Math.round(percent * 100));
  };

  const handlePointerDown = (e: React.PointerEvent) => {
    (e.target as HTMLElement).setPointerCapture(e.pointerId);
    updateValueFromEvent(e.clientX);
  };

  const handlePointerMove = (e: React.PointerEvent) => {
    if (e.buttons > 0) {
      updateValueFromEvent(e.clientX);
    }
  };

  return (
    <div className="flex flex-col gap-3 py-2 mt-2">
      <div className="flex justify-between items-center">
        <span className="text-xs font-medium tracking-widest uppercase text-slate-500 dark:text-slate-400">{label}</span>
        <span className="text-xs font-['Space_Mono'] text-cyan-600 dark:text-cyan-400">{value}%</span>
      </div>
      <div 
        ref={containerRef}
        onPointerDown={handlePointerDown}
        onPointerMove={handlePointerMove}
        className="relative h-6 flex items-center cursor-pointer group touch-none"
      >
        {/* Track Base */}
        <div className="w-full h-1.5 bg-slate-200 dark:bg-white/10 rounded-full relative overflow-hidden shadow-[inset_0_1px_3px_rgba(0,0,0,0.1)] dark:shadow-[inset_0_1px_3px_rgba(0,0,0,0.3)]">
          {/* Active Fill perfectly synced via inline transform scaleX to avoid pixel rounding gaps */}
          <div 
            className="absolute top-0 left-0 h-full bg-cyan-400 dark:bg-cyan-500 rounded-full pointer-events-none transition-none origin-left"
            style={{ width: `${value}%` }}
          />
        </div>
        {/* Animated Thumb */}
        <motion.div
          className="absolute w-4 h-4 bg-white shadow-[0_0_10px_rgba(34,211,238,0.5),0_2px_4px_rgba(0,0,0,0.2)] border-[1.5px] border-cyan-500 rounded-full top-1/2 -mt-2 pointer-events-none"
          style={{ left: `calc(${value}% - 8px)` }}
          whileHover={{ scale: 1.25 }}
          whileTap={{ scale: 1.15 }}
          transition={{ type: "spring", stiffness: 400, damping: 25 }}
        />
      </div>
    </div>
  );
}

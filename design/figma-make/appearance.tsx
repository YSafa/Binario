import React, { createContext, useContext, useMemo, useState } from 'react';

export type CelestialType = 'star' | 'moon';

export interface CelestialPreset {
  id: string;
  name: string;
  code: string;
  type: CelestialType;
  variant: number;
}

const starNames = [
  'Solar', 'Nova', 'Polar', 'Vega', 'Halo', 'Aurora', 'Comet', 'Zenith',
  'Ember', 'Astra', 'Lyra', 'Sirius', 'Dawn', 'Pulse', 'Prism', 'Cosmos',
  'Flare', 'Arctic', 'Lotus', 'Ion', 'Crown', 'Echo', 'Orbit', 'Radiant',
  'Solstice', 'Mirage', 'Nebula', 'Photon', 'Celeste', 'Equinox', 'Lumen', 'Quasar',
];

const starColors = [
  '#F2C94C', '#F59E0B', '#FBBF24', '#FDE047', '#FB923C', '#FF8A5B', '#F97316', '#FDBA74',
  '#67E8F9', '#22D3EE', '#38BDF8', '#60A5FA', '#818CF8', '#A5B4FC', '#C084FC', '#D8B4FE',
  '#E879F9', '#F0ABFC', '#F472B6', '#FB7185', '#FDA4AF', '#5EEAD4', '#2DD4BF', '#6EE7B7',
  '#86EFAC', '#A3E635', '#BEF264', '#D9F99D', '#0EA5E9', '#14B8A6', '#A78BFA', '#93C5FD',
];

const moonNames = [
  'Luna', 'Dusk', 'Eclipse', 'Tide', 'Selene', 'Noctis', 'Crescent', 'Velvet',
  'Indigo', 'Twilight', 'Dream', 'Misty', 'Opal', 'Bluehour', 'Iris', 'Astral',
  'Rosemoon', 'Coral', 'Blush', 'Amethyst', 'Lavender', 'Marine', 'Lagoon', 'Mint',
  'Jade', 'Pearl', 'Frost', 'Silver', 'Cloud', 'Moonstone', 'Horizon', 'Aether',
];

const moonColors = [
  '#B692F6', '#A78BFA', '#8B5CF6', '#C084FC', '#D8B4FE', '#E879F9', '#F0ABFC', '#818CF8',
  '#6366F1', '#7C83FD', '#60A5FA', '#93C5FD', '#38BDF8', '#67E8F9', '#22D3EE', '#5EEAD4',
  '#2DD4BF', '#6EE7B7', '#86EFAC', '#A3E635', '#BEF264', '#F2C94C', '#FBBF24', '#FB923C',
  '#FF8A5B', '#FB7185', '#F472B6', '#FDA4AF', '#F59E0B', '#D97706', '#0EA5E9', '#14B8A6',
];

export const celestialPresets: CelestialPreset[] = [
  ...starNames.map((name, index) => ({
    id: `star-${index + 1}`,
    name,
    code: starColors[index],
    type: 'star' as const,
    variant: index,
  })),
  ...moonNames.map((name, index) => ({
    id: `moon-${index + 1}`,
    name,
    code: moonColors[index],
    type: 'moon' as const,
    variant: index,
  })),
];

interface AppearanceContextValue {
  starPreset: CelestialPreset;
  moonPreset: CelestialPreset;
  selectPreset: (preset: CelestialPreset) => void;
}

const AppearanceContext = createContext<AppearanceContextValue | null>(null);

export function AppearanceProvider({ children }: { children: React.ReactNode }) {
  const [starPreset, setStarPreset] = useState(celestialPresets[0]);
  const [moonPreset, setMoonPreset] = useState(celestialPresets[32]);

  const value = useMemo(() => ({
    starPreset,
    moonPreset,
    selectPreset: (preset: CelestialPreset) => {
      if (preset.type === 'star') setStarPreset(preset);
      else setMoonPreset(preset);
    },
  }), [starPreset, moonPreset]);

  return <AppearanceContext.Provider value={value}>{children}</AppearanceContext.Provider>;
}

export function useAppearance() {
  const context = useContext(AppearanceContext);
  if (!context) throw new Error('useAppearance must be used inside AppearanceProvider');
  return context;
}

function createStarPath(points: number, innerRadius: number, rotation = -90, outerRadius = 14) {
  return Array.from({ length: points * 2 }, (_, index) => {
    const radius = index % 2 === 0 ? outerRadius : innerRadius;
    const angle = ((rotation + (index * 180) / points) * Math.PI) / 180;
    const x = 16 + Math.cos(angle) * radius;
    const y = 16 + Math.sin(angle) * radius;
    return `${index === 0 ? 'M' : 'L'}${x.toFixed(2)} ${y.toFixed(2)}`;
  }).join(' ') + ' Z';
}

export function CelestialGlyph({
  type,
  variant,
  size = 32,
  className = '',
}: {
  type: CelestialType;
  variant: number;
  size?: number;
  className?: string;
}) {
  const style = { width: size, height: size };
  const safeVariant = ((variant % 32) + 32) % 32;
  const glyphId = React.useId().replace(/[^a-zA-Z0-9_-]/g, '');

  if (type === 'star') {
    const pointCounts = [5, 8, 4, 6, 7, 9, 10, 12];
    const family = Math.floor(safeVariant / 8);
    const shapeIndex = safeVariant % 8;
    const points = pointCounts[shapeIndex];
    const innerRadius = [6.1, 4.3, 5.2, 6.8, 7.4, 5.6, 8, 6.4][shapeIndex];
    const mainPath = createStarPath(points, innerRadius, shapeIndex % 2 ? -90 : -90 + 180 / points);

    return (
      <svg viewBox="0 0 32 32" style={style} className={className} aria-hidden="true">
        {family === 0 && <path fill="currentColor" d={mainPath} />}
        {family === 1 && (
          <>
            <path fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinejoin="round" d={mainPath} />
            <circle cx="16" cy="16" r={shapeIndex % 2 ? 3.2 : 4.2} fill="currentColor" />
            {shapeIndex > 3 && <circle cx="16" cy="16" r="1.35" fill="white" fillOpacity=".62" />}
          </>
        )}
        {family === 2 && (
          <>
            <path fill="currentColor" fillOpacity=".38" d={createStarPath(points, Math.max(3.5, innerRadius - 1.4), -90 + 180 / points, 14.5)} />
            <path fill="currentColor" d={createStarPath(Math.max(4, points - 2), 4.5 + (shapeIndex % 3), -90, 10.5)} />
            <circle cx="16" cy="16" r="2.1" fill="white" fillOpacity=".4" />
          </>
        )}
        {family === 3 && (
          <>
            <path fill="currentColor" d={createStarPath(points, Math.min(innerRadius, 6.2), -90, 11.5)} />
            {shapeIndex % 2 === 0 ? (
              <circle cx="16" cy="16" r="14" fill="none" stroke="currentColor" strokeWidth="1.1" strokeDasharray={`${1.5 + shapeIndex / 3} ${2.4 + shapeIndex / 4}`} />
            ) : (
              <ellipse cx="16" cy="16" rx="15" ry={4.5 + shapeIndex / 5} fill="none" stroke="currentColor" strokeWidth="1.1" transform={`rotate(${-28 + shapeIndex * 8} 16 16)`} />
            )}
            <circle cx="16" cy="2.2" r="1" fill="currentColor" />
            <circle cx="16" cy="29.8" r="1" fill="currentColor" />
          </>
        )}
      </svg>
    );
  }

  const maskId = `moon-mask-${glyphId}`;
  const family = Math.floor(safeVariant / 8);
  const phase = safeVariant % 8;
  const crescentSettings = [
    { cutX: 20.5, cutY: 12.5, cutR: 10.5, rotate: 0 },
    { cutX: 22.5, cutY: 14, cutR: 10.5, rotate: 0 },
    { cutX: 11.5, cutY: 13.5, cutR: 10.5, rotate: 180 },
    { cutX: 20.5, cutY: 12.5, cutR: 9, rotate: -32 },
  ][phase % 4];

  const moonBase = phase < 4 ? (
    <>
      <defs>
        <mask id={maskId}>
          <circle cx="16" cy="16" r="12" fill="white" />
          <circle cx={crescentSettings.cutX} cy={crescentSettings.cutY} r={crescentSettings.cutR} fill="black" />
        </mask>
      </defs>
      <circle
        cx="16"
        cy="16"
        r="12"
        fill="currentColor"
        mask={`url(#${maskId})`}
        transform={`rotate(${crescentSettings.rotate} 16 16)`}
      />
    </>
  ) : phase === 4 ? (
    <path fill="currentColor" d="M16 4a12 12 0 010 24V4zM16 4a12 12 0 000 24" />
  ) : phase === 5 ? (
    <>
      <defs>
        <mask id={maskId}>
          <circle cx="16" cy="16" r="12" fill="white" />
          <circle cx="7.5" cy="13" r="8.5" fill="black" />
        </mask>
      </defs>
      <circle cx="16" cy="16" r="12" fill="currentColor" mask={`url(#${maskId})`} />
    </>
  ) : phase === 6 ? (
    <>
      <circle cx="16" cy="16" r="11.5" fill="currentColor" />
      <circle cx="11.5" cy="11.5" r="2.2" fill="white" fillOpacity=".25" />
      <circle cx="19.8" cy="18.5" r="3" fill="white" fillOpacity=".18" />
      <circle cx="12.5" cy="22" r="1.2" fill="white" fillOpacity=".22" />
    </>
  ) : (
    <>
      <path d="M23.8 24.2A11.7 11.7 0 0110.2 5.1 12.3 12.3 0 1023.8 24.2z" fill="currentColor" />
      <path d="M20.8 8.2A8.7 8.7 0 0112 23.4" fill="none" stroke="currentColor" strokeWidth="1.4" strokeLinecap="round" />
    </>
  );

  return (
    <svg viewBox="0 0 32 32" style={style} className={className} aria-hidden="true">
      {moonBase}
      {family === 1 && (
        <>
          <ellipse cx="16" cy="16" rx="15" ry={4.2 + phase * .22} fill="none" stroke="currentColor" strokeWidth="1.15" transform={`rotate(${-25 + phase * 7} 16 16)`} />
          <circle cx={27 - phase * .3} cy={10 + phase * .45} r="1.2" fill="currentColor" />
        </>
      )}
      {family === 2 && (
        <>
          <path d="M25 3.5l1 3 3 1-3 1-1 3-1-3-3-1 3-1 1-3z" fill="currentColor" />
          {phase % 2 === 0
            ? <path d="M6 20l.7 2.1 2.1.7-2.1.7L6 25.6l-.7-2.1-2.1-.7 2.1-.7L6 20z" fill="currentColor" />
            : <circle cx="6.5" cy="22.5" r="1.3" fill="currentColor" />}
        </>
      )}
      {family === 3 && (
        <>
          <circle cx="16" cy="16" r={14 - phase * .18} fill="none" stroke="currentColor" strokeWidth="1" strokeDasharray={`${1.5 + phase * .35} ${2.2 + phase * .2}`} />
          <path d={`M${7 + phase * .3} ${22 - phase * .25}c4.8 2.1 10.2 1.1 14-2.2`} fill="none" stroke="currentColor" strokeWidth="1.1" strokeLinecap="round" />
        </>
      )}
    </svg>
  );
}

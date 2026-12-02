export type SymbolType = 'empty' | 'star' | 'moon';
export type ConstraintType = 'equal' | 'different';
export type Direction = 'horizontal' | 'vertical';

export interface Constraint {
  id: string;
  row: number;
  col: number;
  direction: Direction;
  type: ConstraintType;
}

export interface CellData {
  id: string;
  row: number;
  col: number;
  value: SymbolType;
  isFixed: boolean;
}

export type Difficulty = 'easy' | 'medium' | 'hard';

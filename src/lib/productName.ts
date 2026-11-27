const NUM = '\\d+(?:[.,]\\d+)?';
const UNIT = '(?:см|мм|кг|гр|г|мл|л|шт|таб|ml|kg|g)\\.?';
const MEASURE = `(?:${NUM}(?:\\s*[×x*]\\s*${NUM})+|${NUM}(?:\\s*[–-]\\s*${NUM})?)\\s*${UNIT}(?:\\s*[×x*]\\s*${NUM}\\s*${UNIT})*`;
const MEASURE_PATTERN = new RegExp(`(?<![\\p{L}\\d])(?:\\s*[,/(]\\s*|\\s+)?${MEASURE}(?![\\p{L}\\d])`, 'giu');

export function stripMeasures(name: string): string {
  return name
    .replace(MEASURE_PATTERN, '')
    .replace(/\(\s*\)/g, '')
    .replace(/\s{2,}/g, ' ')
    .replace(/[\s,/–-]+$/, '')
    .trim();
}

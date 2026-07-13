// Configurable display order for governorates and areas.
// Keys must match the `key` column in the `governorates` / `areas` tables.
// Edit these arrays to change the order in all dropdowns across the app
// (create form, edit form, SearchBox, admin pages).

// ─── Governorate order ────────────────────────────────────────────────────────

const GOVERNORATE_ORDER: readonly string[] = [
  'damascus',
  'rural_damascus',
  'aleppo',
  'homs',
  'latakia',
  'tartus',
  'hama',
  'idlib',
  'daraa',
  'sweida',
  'deir_ez_zor',
  'hasakah',
  'raqqa',
  'quneitra',
];

// ─── Area order per governorate ───────────────────────────────────────────────
// Only governorates listed here get custom ordering.
// Areas not in the list appear after the listed ones, in the DB's base order
// (Arabic alphabetical by name_ar).

const AREA_ORDER: Readonly<Record<string, readonly string[]>> = {
  rural_damascus: [
    'airport-road', // طريق المطار
    'al-kiswah', // الكسوة
    'drousha', // دروشا
    'khan-al-shih', // خان الشيح
    'zabadani', // الزبداني
  ],
};

// ─── Helpers ──────────────────────────────────────────────────────────────────

function applyOrder<T extends { key: string }>(items: T[], order: readonly string[]): T[] {
  const rank = new Map(order.map((k, i) => [k, i]));
  return [...items].sort((a, b) => {
    const ra = rank.get(a.key) ?? order.length;
    const rb = rank.get(b.key) ?? order.length;
    return ra - rb;
  });
}

export function sortGovernorates<T extends { key: string }>(items: T[]): T[] {
  return applyOrder(items, GOVERNORATE_ORDER);
}

// governorateKey: the `key` column value of the selected governorate.
// Returns items unchanged when no custom order is defined for that governorate.
export function sortAreas<T extends { key: string }>(governorateKey: string, items: T[]): T[] {
  const order = AREA_ORDER[governorateKey];
  return order ? applyOrder(items, order) : items;
}

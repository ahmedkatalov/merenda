/** Match catalogue names without adding fields to the API contract. */
export function categoryIcon(name: string, slug: string, fallback = 'utensils'): string {
  const label = `${name} ${slug}`.toLowerCase();
  const matches: [RegExp, string][] = [
    [/фаст.?фуд|fast.?food|бургер|burger/, 'burger'],
    [/хот.?дог|hot.?dog/, 'hot-dog'],
    [/шаурм|шаверм|ролл|wrap|shawarma/, 'sandwich'],
    [/закуск|snack|фри|fries|картоф|наггет/, 'french-fries'],
    [/завтрак|breakfast|яич|омлет/, 'egg-fried'],
    [/салат|salad|боул|bowl/, 'salad'],
    [/суп|soup/, 'soup'],
    [/паст|pasta|лапш/, 'utensils-crossed'],
    [/пицц|пинц|pizza/, 'pizza'],
    [/горяч|hot|мяс|стейк/, 'flame'],
    [/сэндвич|сандвич|sandwich|тост/, 'sandwich'],
    [/выпеч|круассан|croissant|bakery/, 'croissant'],
    [/десерт|dessert|торт|cake/, 'cake-slice'],
    [/морожен|ice.?cream/, 'ice-cream-cone'],
    [/кофе|coffee|раф|raf|капуч|латте/, 'coffee'],
    [/чай|tea/, 'leaf'],
    [/фреш|fresh|сок|juice/, 'citrus'],
    [/мохито|mokhito|mojito/, 'sprout'],
    [/лимонад|lemonade|limonad/, 'glass-water'],
    [/коктейл|cocktail|kokteyl/, 'martini'],
    [/холод|cold|газиров|gazirov|напит|drink|napit/, 'cup-soda'],
  ];
  return matches.find(([pattern]) => pattern.test(label))?.[1] ?? fallback;
}

import { useMemo } from 'react';
import { getSectionSettings, type PageSection, type Product } from '@merenda/shared';
import { Container } from '@/components/ui/Container';
import { SectionHeading } from '@/components/ui/SectionHeading';
import { Reveal } from '@/components/motion/Reveal';
import { useMenuIndex } from '@/features/menu/hooks/useMenuIndex';
import { ProductCard } from '@/features/menu/ProductCard';
import { SectionShell } from './SectionShell';

const PICK: Record<'recommended' | 'popular' | 'new', (p: Product) => boolean> = {
  recommended: (p) => p.isRecommended,
  popular: (p) => p.isPopular,
  new: (p) => p.isNew,
};

/** Horizontal snap-scroll strip of highlighted products. Hidden when empty. */
export function Recommended({ section, anchorId }: { section: PageSection; anchorId: string }) {
  const s = getSectionSettings<'recommended'>(section);
  const { allProducts, menuIdByProduct, menus } = useMenuIndex();
  const items = useMemo(
    () => allProducts.filter((p) => p.availability === 'available' && PICK[s.source](p)).slice(0, Math.max(1, s.limit)),
    [allProducts, s.source, s.limit],
  );
  if (!items.length) return null;
  const settings = { showImages: true, showDescriptions: true, showTags: false, imageAspect: '4:3' as const };

  return (
    <SectionShell section={section} anchorId={anchorId} className="recommendation-section overflow-hidden">
      <Container>
        <Reveal>
          <SectionHeading title={s.title} subtitle={s.subtitle} className="mb-5 md:mb-7" />
        </Reveal>
      </Container>
      <div className="-mx-0">
        {/* Unrevealed cards are shifted down; keep their overflow from capturing page scrolls. */}
        <ul className="recommendation-strip flex snap-x snap-proximity touch-auto overscroll-x-contain gap-3 overflow-x-auto overflow-y-hidden px-4 pb-3 scrollbar-none sm:px-6 lg:mx-auto lg:max-w-site lg:px-8 [scroll-padding-inline:1rem]">
          {items.map((p, i) => {
            const menuId = menuIdByProduct.get(p.id) ?? '';
            const fallbackIcon = menus.find((m) => m.id === menuId)?.icon || 'utensils';
            return (
              <Reveal key={p.id} as="li" delay={Math.min(i, 5) * 0.04} className="shrink-0 snap-start">
                <ProductCard product={p} menuId={menuId} settings={settings} fallbackIcon={fallbackIcon} sizes="(min-width: 768px) 240px, 46vw" />
              </Reveal>
            );
          })}
        </ul>
      </div>
    </SectionShell>
  );
}

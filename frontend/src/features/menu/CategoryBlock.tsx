import type { MenuSectionSettings, Product, PublicCategory } from '@merenda/shared';
import { MediaImage } from '@/components/ui/MediaImage';
import { Icon } from '@/components/ui/Icon';
import { Reveal } from '@/components/motion/Reveal';
import { cn } from '@/lib/cn';
import { t } from '@/lib/i18n';
import { ProductCard } from './ProductCard';
import { ProductCompactRow } from './ProductCompactRow';
import { ProductRow } from './ProductRow';
import { categoryAnchor } from './visibility';
import { categoryIcon } from './categoryIcon';
import { ProductRail } from './ProductRail';

interface Props {
  category: PublicCategory;
  products: Product[];
  menuId: string;
  settings: MenuSectionSettings;
  fallbackIcon: string;
  columns: { mobile: number; tablet: number; desktop: number };
}

export function CategoryBlock({ category, products, menuId, settings, fallbackIcon, columns }: Props) {
  const compact = settings.cardStyle === 'compact';
  const cards = settings.cardStyle === 'cards';
  const icon = categoryIcon(category.name, category.slug, fallbackIcon);
  const mobileSize = cards ? '(min-width: 400px) 320px, 80vw' : `${Math.round(100 / columns.mobile)}vw`;
  const sizes = `(min-width: 1024px) ${Math.round(100 / columns.desktop)}vw, (min-width: 768px) ${Math.round(100 / columns.tablet)}vw, ${mobileSize}`;
  const content = products.map((product, i) => {
    const props = { product, menuId, settings, fallbackIcon: icon, sizes };
    if (settings.cardStyle === 'list') return <ProductRow key={product.id} {...props} />;
    if (compact) return <ProductCompactRow key={product.id} {...props} />;
    return (
      <Reveal key={product.id} as="div" delay={Math.min(i, 6) * 0.04}>
        <ProductCard {...props} className="h-full" />
      </Reveal>
    );
  });

  return (
    <section id={categoryAnchor(category.id)} aria-labelledby={`${categoryAnchor(category.id)}-title`} className="mb-10 md:mb-14" style={{ scrollMarginTop: 'calc(var(--sticky-top) + var(--catnav-h) + 12px)' }}>
      <header className="mb-4 flex items-center gap-3 md:mb-5">
        {category.image ? (
          <MediaImage media={category.image} aspectClass="aspect-square" className="size-12 shrink-0 rounded-2xl" sizes="48px" rounded={false} />
        ) : (
          <span className="flex size-12 shrink-0 items-center justify-center rounded-2xl border border-primary/10 bg-primary-soft text-primary" aria-hidden>
            <Icon name={icon} className="size-6" strokeWidth={1.5} />
          </span>
        )}
        <div className="min-w-0">
          <h3 id={`${categoryAnchor(category.id)}-title`} className="text-[1.375rem] leading-tight md:text-[1.625rem]">
            {category.name}
          </h3>
          {category.description ? <p className="mt-0.5 text-[0.875rem] text-muted">{category.description}</p> : null}
          <p className="mt-1 text-[0.8125rem] text-muted">{t.menu.productCount(products.length)}</p>
        </div>
      </header>
      {cards ? (
        <ProductRail count={products.length} label={category.name} columns={columns}>{content}</ProductRail>
      ) : (
        <div
          className={cn('product-grid', compact && 'gap-x-10 gap-y-1 md:gap-y-1')}
          style={{
            ['--cols-mobile' as string]: columns.mobile,
            ['--cols-tablet' as string]: columns.tablet,
            ['--cols-desktop' as string]: columns.desktop,
          }}
        >
          {content}
        </div>
      )}
    </section>
  );
}

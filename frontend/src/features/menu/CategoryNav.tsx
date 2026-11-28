import { Check, LayoutGrid } from 'lucide-react';
import { useEffect, useLayoutEffect, useRef, useState } from 'react';
import type { Media } from '@merenda/shared';
import { Icon } from '@/components/ui/Icon';
import { MediaImage } from '@/components/ui/MediaImage';
import { Sheet } from '@/components/ui/Sheet';
import { cn } from '@/lib/cn';
import { t } from '@/lib/i18n';

export interface CategoryNavItem {
  id: string;
  anchor: string;
  name: string;
  icon: string;
  image: Media | null;
  count: number;
}

interface Props {
  items: CategoryNavItem[];
  activeAnchor: string | null;
  onSelect: (anchor: string) => void;
}

/** A thumb-friendly rail and a full category picker for longer menus. */
export function CategoryNav({ items, activeAnchor, onSelect }: Props) {
  const barRef = useRef<HTMLDivElement>(null);
  const scrollerRef = useRef<HTMLDivElement>(null);
  const [pickerOpen, setPickerOpen] = useState(false);
  const hasNavigation = items.length > 1;

  useLayoutEffect(() => {
    const bar = barRef.current;
    if (!bar || !hasNavigation) return;
    const root = document.documentElement;
    const update = (): void => root.style.setProperty('--catnav-h', `${bar.offsetHeight}px`);
    update();
    const ro = new ResizeObserver(update);
    ro.observe(bar);
    return () => {
      ro.disconnect();
      root.style.setProperty('--catnav-h', '0px');
    };
  }, [hasNavigation]);

  useEffect(() => {
    const scroller = scrollerRef.current;
    if (!scroller || !activeAnchor) return;
    const chip = scroller.querySelector<HTMLElement>(`[data-anchor="${activeAnchor}"]`);
    if (!chip) return;
    const left = scroller.scrollLeft + chip.getBoundingClientRect().left - scroller.getBoundingClientRect().left;
    scroller.scrollTo({
      left: Math.max(0, left - (scroller.clientWidth - chip.offsetWidth) / 2),
      behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth',
    });
  }, [activeAnchor, items]);

  if (!hasNavigation) return null;

  return (
    <>
      <div ref={barRef} className="category-navigation" style={{ top: 'var(--sticky-top)' }}>
        <nav aria-label={t.menu.categories} className="flex min-w-0 items-center gap-2">
          <div ref={scrollerRef} className="category-navigation-scroll scrollbar-none">
            {items.map((item) => {
              const isActive = item.anchor === activeAnchor;
              return (
                <button
                  key={item.id}
                  type="button"
                  data-anchor={item.anchor}
                  aria-current={isActive ? 'true' : undefined}
                  onClick={() => onSelect(item.anchor)}
                  className={cn('category-chip', isActive && 'category-chip-active')}
                >
                  {item.image ? (
                    <MediaImage media={item.image} alt="" aspectClass="aspect-square" className="category-chip-icon" sizes="36px" rounded={false} />
                  ) : (
                    <span className="category-chip-icon" aria-hidden>
                      <Icon name={item.icon} className="size-5" strokeWidth={1.75} />
                    </span>
                  )}
                  <span className="max-w-40 whitespace-normal text-left leading-tight">{item.name}</span>
                </button>
              );
            })}
          </div>
          <button
            type="button"
            onClick={() => setPickerOpen(true)}
            className="category-picker-trigger"
            aria-label={t.menu.allCategories}
            aria-haspopup="dialog"
            aria-expanded={pickerOpen}
            title={t.menu.allCategories}
          >
            <LayoutGrid className="size-5" strokeWidth={1.75} aria-hidden />
          </button>
        </nav>
      </div>
      <Sheet open={pickerOpen} onClose={() => setPickerOpen(false)} title={t.menu.allCategories}>
        <p className="mb-5 text-[0.9375rem] text-muted">{t.menu.chooseCategory}</p>
        <div className="grid grid-cols-2 gap-2.5">
          {items.map((item) => {
            const isActive = item.anchor === activeAnchor;
            return (
              <button
                key={item.id}
                type="button"
                aria-current={isActive ? 'true' : undefined}
                className={cn('category-picker-item', isActive && 'category-picker-item-active')}
                onClick={() => {
                  setPickerOpen(false);
                  // Wait for the sheet to release its body scroll lock.
                  window.requestAnimationFrame(() => onSelect(item.anchor));
                }}
              >
                {item.image ? (
                  <div className="relative mb-3 w-full">
                    <MediaImage media={item.image} alt="" aspectClass="aspect-[8/5]" className="rounded-xl" sizes="(min-width: 640px) 240px, 40vw" rounded={false} />
                    <span className="absolute bottom-1.5 left-1.5 flex size-7 items-center justify-center rounded-lg bg-surface-solid/90 text-primary" aria-hidden>
                      <Icon name={item.icon} className="size-4" strokeWidth={1.75} />
                    </span>
                    {isActive ? <span className="absolute right-1.5 top-1.5 flex size-6 items-center justify-center rounded-full bg-primary text-on-primary"><Check className="size-4" aria-hidden /></span> : null}
                  </div>
                ) : (
                  <span className="mb-3 flex w-full items-center justify-between">
                    <span className="category-picker-icon"><Icon name={item.icon} className="size-6" strokeWidth={1.5} aria-hidden /></span>
                    {isActive ? <Check className="size-4 text-primary" aria-hidden /> : null}
                  </span>
                )}
                <span className="font-semibold leading-snug">{item.name}</span>
                <span className="mt-1 text-[0.8125rem] text-muted">{t.menu.productCount(item.count)}</span>
              </button>
            );
          })}
        </div>
      </Sheet>
    </>
  );
}

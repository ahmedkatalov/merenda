import { MoveHorizontal } from 'lucide-react';
import { useLayoutEffect, useRef, useState, type KeyboardEvent, type ReactNode } from 'react';
import { t } from '@/lib/i18n';

interface Props {
  children: ReactNode;
  count: number;
  label: string;
  columns: { tablet: number; desktop: number };
}

/** Native touch scrolling preserves vertical page gestures and pinch zoom. */
export function ProductRail({ children, count, label, columns }: Props) {
  const ref = useRef<HTMLDivElement>(null);
  const [position, setPosition] = useState(1);
  const [lastVisible, setLastVisible] = useState(1);

  const updatePosition = (): void => {
    const rail = ref.current;
    const first = rail?.firstElementChild as HTMLElement | null;
    if (!rail || !first) return;
    const style = getComputedStyle(rail);
    const gap = parseFloat(style.columnGap) || 0;
    const step = first.offsetWidth + gap;
    const firstVisible = Math.min(count, Math.max(1, Math.round(rail.scrollLeft / step) + 1));
    setPosition(firstVisible);
    const visibleWidth = rail.clientWidth - (parseFloat(style.paddingLeft) || 0) - (parseFloat(style.paddingRight) || 0);
    setLastVisible(Math.min(count, firstVisible + Math.ceil(visibleWidth / step) - 1));
  };

  useLayoutEffect(() => {
    const rail = ref.current;
    if (!rail) return;
    updatePosition();
    const observer = new ResizeObserver(updatePosition);
    observer.observe(rail);
    return () => observer.disconnect();
  }, [count]);

  const onKey = (event: KeyboardEvent<HTMLDivElement>): void => {
    const rail = ref.current;
    if (!rail || event.target !== event.currentTarget || rail.scrollWidth <= rail.clientWidth) return;
    if (event.key !== 'ArrowRight' && event.key !== 'ArrowLeft') return;
    event.preventDefault();
    const first = rail.firstElementChild as HTMLElement | null;
    if (!first) return;
    const step = first.offsetWidth + (parseFloat(getComputedStyle(rail).columnGap) || 0);
    rail.scrollBy({
      left: event.key === 'ArrowRight' ? step : -step,
      behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth',
    });
  };

  return (
    <>
      <div
        ref={ref}
        role="region"
        aria-label={label}
        tabIndex={count > 1 ? 0 : undefined}
        onKeyDown={onKey}
        onScroll={updatePosition}
        className="menu-strip scrollbar-none"
        data-single={count === 1 || undefined}
        style={{ ['--cols-tablet' as string]: columns.tablet, ['--cols-desktop' as string]: columns.desktop }}
      >
        {children}
      </div>
      {count > 1 ? (
        <div className="mt-1 flex items-center gap-3 md:hidden">
          <span className="inline-flex shrink-0 items-center gap-2 text-[0.8125rem] text-muted">
            <MoveHorizontal className="size-4" strokeWidth={1.5} aria-hidden />
            {t.menu.swipeProducts}
          </span>
          <div className="h-1 flex-1 overflow-hidden rounded-full bg-border/70" aria-hidden>
            <div className="h-full rounded-full bg-primary/70 transition-[width] duration-200" style={{ width: `${lastVisible / count * 100}%` }} />
          </div>
          <span className="text-[0.75rem] font-medium tabular-nums text-muted" aria-label={t.menu.productRange(position, lastVisible, count)}>{position === lastVisible ? position : `${position}–${lastVisible}`} / {count}</span>
        </div>
      ) : null}
    </>
  );
}

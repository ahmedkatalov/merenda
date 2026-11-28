import { LayoutGroup, motion } from 'motion/react';
import { Clock } from 'lucide-react';
import type { PublicMenu, SiteStatus } from '@merenda/shared';
import { Icon } from '@/components/ui/Icon';
import { cn } from '@/lib/cn';
import { t } from '@/lib/i18n';

interface Props {
  menus: PublicMenu[];
  activeId: string;
  onChange: (id: string) => void;
  status: SiteStatus;
}

export function menuStatusHint(menu: PublicMenu, status: SiteStatus): string | null {
  if (!menu.scheduleId) return null;
  const s = status.schedules.find((x) => x.scheduleId === menu.scheduleId);
  return s?.message || null;
}

/** Segmented control for switching between menus (e.g. Кухня / Бар). */
export function MenuTabs({ menus, activeId, onChange, status }: Props) {
  const active = menus.find((m) => m.id === activeId) ?? menus[0];
  const hint = active ? menuStatusHint(active, status) : null;
  const activeSchedule = active?.scheduleId ? status.schedules.find((x) => x.scheduleId === active.scheduleId) : undefined;

  return (
    <div className="mb-4 flex flex-col items-start gap-2 md:mb-5">
      <LayoutGroup id="menu-tabs">
        <div role="group" aria-label={t.menu.menus} className="menu-tabs scrollbar-none">
          {menus.map((menu) => {
            const isActive = menu.id === active?.id;
            return (
              <button
                key={menu.id}
                type="button"
                aria-pressed={isActive}
                onClick={() => onChange(menu.id)}
                className={cn(
                  'menu-tab',
                  isActive ? 'text-on-primary' : 'text-heading hover:bg-surface-solid',
                )}
              >
                {isActive ? (
                  <motion.span
                    layoutId="menu-tab-indicator"
                    className="absolute inset-0 rounded-[inherit] bg-primary shadow-card"
                    transition={{ type: 'spring', stiffness: 500, damping: 40 }}
                  />
                ) : null}
                <span className="relative inline-flex items-center gap-3">
                  <span className={cn('menu-tab-icon', isActive ? 'bg-white/15' : 'bg-primary-soft text-primary')}>
                    <Icon name={menu.icon || 'utensils'} className="size-5" strokeWidth={1.75} aria-hidden />
                  </span>
                  {menu.name}
                </span>
              </button>
            );
          })}
        </div>
      </LayoutGroup>
      {hint ? (
        <p className={cn('flex items-center gap-2 text-[0.875rem]', activeSchedule && !activeSchedule.isOpen ? 'text-warning' : 'text-muted')}>
          <Clock className="size-4 shrink-0" strokeWidth={1.75} aria-hidden />
          {hint}
        </p>
      ) : null}
    </div>
  );
}

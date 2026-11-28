import { AnimatePresence, motion, useAnimationControls, useReducedMotion } from 'motion/react';
import { ShoppingBag } from 'lucide-react';
import { useEffect } from 'react';
import { formatMoney } from '@merenda/shared';
import { t } from '@/lib/i18n';
import { useSiteData } from '@/features/site/SiteContext';
import { useCartCount, useCartTotal } from './hooks/useCart';
import { useCartStore } from './store';
import { useCartUi } from './uiStore';

/** A stable cart target with a quiet spring response to each new item. */
export function CartPill() {
  const count = useCartCount();
  const total = useCartTotal();
  const lastAddedAt = useCartStore((s) => s.lastAddedAt);
  const openCart = useCartUi((s) => s.openCart);
  const { currency } = useSiteData();
  const reduce = useReducedMotion();
  const feedback = useAnimationControls();

  useEffect(() => {
    if (count > 0 && lastAddedAt) void feedback.start({ scale: reduce ? 1 : [1, 1.018, 1], transition: { duration: 0.3 } });
  }, [lastAddedAt, count, feedback, reduce]);

  return (
    <>
      <span className="sr-only" role="status" aria-live="polite" aria-atomic="true">
        {count > 0 ? t.a11y.cartCount(count) + '. ' + formatMoney(total, currency) : ''}
      </span>
      <AnimatePresence>
        {count > 0 ? (
          <motion.div
            className="fixed inset-x-0 z-40 flex justify-center px-4 md:hidden"
            style={{ bottom: 'calc(env(safe-area-inset-bottom, 0px) + 0.75rem)' }}
            initial={{ y: reduce ? 0 : 72, opacity: 0 }}
            animate={{ y: 0, opacity: 1 }}
            exit={{ y: reduce ? 0 : 72, opacity: 0 }}
            transition={{ type: 'spring', stiffness: 400, damping: 34 }}
          >
            <motion.button
              type="button"
              onClick={openCart}
              animate={feedback}
              className="cart-dock"
              aria-label={t.cart.open + '. ' + t.a11y.cartCount(count)}
            >
              <span className="flex items-center gap-2.5">
                <ShoppingBag className="size-5" strokeWidth={1.7} aria-hidden />
                <span>{t.cart.title}</span>
                <motion.span key={count} className="cart-dock-count" initial={{ opacity: 0, y: reduce ? 0 : 4 }} animate={{ opacity: 1, y: 0 }}>{count}</motion.span>
              </span>
              <motion.span key={total} className="font-bold tabular-nums" initial={{ opacity: 0, y: reduce ? 0 : 4 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: 0.18 }}>
                {formatMoney(total, currency)}
              </motion.span>
            </motion.button>
          </motion.div>
        ) : null}
      </AnimatePresence>
    </>
  );
}

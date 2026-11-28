import { AnimatePresence, motion, useReducedMotion } from 'motion/react';
import { Check, Info, Minus } from 'lucide-react';
import type { Product } from '@merenda/shared';
import { t } from '@/lib/i18n';
import type { useProductAction } from './useProductAction';

type Action = ReturnType<typeof useProductAction>;

export function ProductTapTarget({ product, action }: { product: Product; action: Action }) {
  return (
    <button
      type="button"
      className="product-tap-target"
      onClick={action.onTap}
      aria-label={action.canAdd ? t.menu.addToCart + ': ' + product.name + '. ' + t.menu.inCart + ': ' + action.quantity : product.name + '. ' + t.common.more}
      aria-disabled={action.canAdd && action.quantity >= 99 || undefined}
    />
  );
}

export function ProductInfoButton({ product, onClick }: { product: Product; onClick: () => void }) {
  return (
    <button type="button" onClick={onClick} onPointerDown={(event) => event.stopPropagation()} className="product-info" aria-label={t.menu.details + ': ' + product.name} title={t.menu.details}>
      <span><Info className="size-[1.0625rem]" strokeWidth={1.75} aria-hidden /></span>
    </button>
  );
}

export function ProductQuantity({ product, action }: { product: Product; action: Action }) {
  const reduce = useReducedMotion();
  return (
    <AnimatePresence initial={false}>
      {action.quantity > 0 ? (
        <motion.div
          className="product-quantity"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          transition={{ duration: 0.16 }}
          role="group"
          aria-label={t.menu.inCart + ': ' + product.name}
        >
          <button type="button" onClick={action.decrease} onPointerDown={(event) => event.stopPropagation()} aria-label={(action.quantity === 1 ? t.cart.remove : t.a11y.decrease) + ': ' + product.name}>
            <Minus className="size-4" strokeWidth={2} aria-hidden />
          </button>
          <motion.span key={action.quantity} initial={{ opacity: 0, y: reduce ? 0 : 5 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: 0.16 }}>
            {action.quantity}
          </motion.span>
        </motion.div>
      ) : null}
    </AnimatePresence>
  );
}

export function ProductTapFeedback({ visible }: { visible: boolean }) {
  const reduce = useReducedMotion();
  return (
    <AnimatePresence>
      {visible ? (
        <motion.span
          className="product-tap-feedback"
          initial={{ opacity: 0, scale: reduce ? 1 : 0.75 }}
          animate={{ opacity: 1, scale: 1 }}
          exit={{ opacity: 0, scale: reduce ? 1 : 1.08 }}
          transition={{ duration: 0.18 }}
          aria-hidden
        >
          <Check className="size-6" strokeWidth={2} />
        </motion.span>
      ) : null}
    </AnimatePresence>
  );
}

import { useEffect, useRef, useState } from 'react';
import type { Product } from '@merenda/shared';
import { useCartQuantity } from '@/features/cart/hooks/useCart';
import { useCartStore } from '@/features/cart/store';
import { useOrdering } from '@/features/order/ordering';
import { useToastStore } from '@/components/ui/Toast';
import { mediaUrl } from '@/lib/api';
import { t } from '@/lib/i18n';
import { useProductSheet } from './productSheetStore';

export function cartImage(product: Product): string | null {
  const media = product.image ?? product.gif;
  return media ? mediaUrl(media.thumbUrl || media.url) : null;
}

/** A tap orders one item; details and undo remain independent controls. */
export function useProductAction(product: Product, menuId: string) {
  const { forMenu } = useOrdering();
  const ordering = forMenu(menuId);
  const quantity = useCartQuantity(product.id);
  const open = useProductSheet((s) => s.open);
  const push = useToastStore((s) => s.push);
  const [justAdded, setJustAdded] = useState(false);
  const timer = useRef<number | null>(null);
  const canAdd = ordering.canOrder && product.availability === 'available';

  useEffect(() => () => {
    if (timer.current !== null) window.clearTimeout(timer.current);
  }, []);

  const openDetails = (): void => open(product, menuId);
  const onTap = (): void => {
    if (!canAdd) {
      openDetails();
      return;
    }
    const cart = useCartStore.getState();
    const current = cart.items.find((item) => item.productId === product.id)?.quantity ?? 0;
    if (current >= 99) {
      push(t.menu.quantityLimit, 'warning');
      return;
    }
    cart.add({ productId: product.id, name: product.name, priceMinor: product.priceMinor, imageUrl: cartImage(product) });
    setJustAdded(true);
    if (timer.current !== null) window.clearTimeout(timer.current);
    timer.current = window.setTimeout(() => setJustAdded(false), 550);
  };
  const decrease = (): void => {
    const cart = useCartStore.getState();
    const current = cart.items.find((item) => item.productId === product.id)?.quantity ?? 0;
    cart.setQuantity(product.id, current - 1);
    setJustAdded(false);
  };
  return { quantity, canAdd, justAdded, onTap, openDetails, decrease };
}

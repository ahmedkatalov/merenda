import { cn } from '@/lib/cn';
import { ProductCard, type ProductCardProps } from './ProductCard';

/** Dense text-only variant; composition stays behind the information button. */
export function ProductCompactRow({ settings, className, ...props }: ProductCardProps) {
  return <ProductCard {...props} settings={{ ...settings, showImages: false }} className={cn('product-card-compact', className)} />;
}

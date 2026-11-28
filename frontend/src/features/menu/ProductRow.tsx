import { cn } from '@/lib/cn';
import { ProductCard, type ProductCardProps } from './ProductCard';

/** The same tap-to-add interaction in a horizontal photograph-and-text row. */
export function ProductRow({ className, ...props }: ProductCardProps) {
  return <ProductCard {...props} layout="row" sizes="112px" className={cn('product-card-row', className)} />;
}

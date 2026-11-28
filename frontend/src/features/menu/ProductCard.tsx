import { Check } from 'lucide-react';
import type { MenuSectionSettings, Product } from '@merenda/shared';
import { MediaImage } from '@/components/ui/MediaImage';
import { Price } from '@/components/ui/Price';
import { cn } from '@/lib/cn';
import { ASPECT_CLASS } from '@/lib/media';
import { t } from '@/lib/i18n';
import { useSiteData } from '@/features/site/SiteContext';
import { ProductInfoButton, ProductQuantity, ProductTapFeedback, ProductTapTarget } from './ProductControls';
import { useProductAction } from './useProductAction';

export interface ProductCardProps {
  product: Product;
  menuId: string;
  settings: Pick<MenuSectionSettings, 'showImages' | 'showDescriptions' | 'showTags' | 'imageAspect'>;
  fallbackIcon: string;
  className?: string;
  sizes?: string;
  layout?: 'card' | 'row';
}

/** Compact photograph + name + price. The card itself adds one item. */
export function ProductCard({ product, menuId, settings, fallbackIcon, className, sizes, layout = 'card' }: ProductCardProps) {
  const { currency } = useSiteData();
  const action = useProductAction(product, menuId);
  const unavailable = product.availability !== 'available';
  const media = product.gif ?? product.image;
  const marker = unavailable ? t.menu.unavailable : !settings.showTags ? null : product.isNew ? t.menu.new : product.isPopular ? t.menu.hit : product.isRecommended ? t.menu.recommendedShort : null;
  return (
    <article
      className={cn('product-card', action.quantity > 0 && 'product-card-selected', !settings.showImages && 'product-card-no-image', unavailable && 'product-card-unavailable', className)}
    >
      <ProductTapTarget product={product} action={action} />
      {settings.showImages ? (
        <div className="product-card-visual">
          <MediaImage media={media} aspectClass={layout === 'row' ? 'h-full min-h-32 w-full' : media ? ASPECT_CLASS[settings.imageAspect] : 'aspect-[3/2]'} fallbackIcon={fallbackIcon} rounded={false} sizes={sizes} imgClassName="product-card-photo" />
          {marker ? <span className={cn('product-marker', unavailable && 'product-marker-unavailable')}>{marker}</span> : null}
          <ProductQuantity product={product} action={action} />
          <ProductTapFeedback visible={action.justAdded} />
        </div>
      ) : null}
      <div className="product-card-content">
        {!settings.showImages && marker ? <span className="product-marker product-marker-inline">{marker}</span> : null}
        <h3 className="product-name">{product.name}</h3>
        <div className="product-card-footer">
          <Price priceMinor={product.priceMinor} oldPriceMinor={product.oldPriceMinor} currency={currency} size="sm" className="product-price" />
          {action.quantity > 0 ? <Check className="size-4 shrink-0 text-primary" aria-hidden /> : null}
        </div>
      </div>
      {settings.showDescriptions || product.attributes.length > 0 ? <ProductInfoButton product={product} onClick={action.openDetails} /> : null}
      {!settings.showImages ? <ProductQuantity product={product} action={action} /> : null}
    </article>
  );
}

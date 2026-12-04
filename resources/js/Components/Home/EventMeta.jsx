import { Fragment } from 'react';

export default function EventMeta({ category = '', location = '', venue = '' }) {
    const items = [];

    if (category) {
        items.push({ text: category, kind: 'category' });
    }

    if (location) {
        items.push({ text: location, kind: 'meta' });
    }

    if (venue) {
        items.push({ text: venue, kind: 'meta' });
    }

    if (items.length === 0) {
        return null;
    }

    return (
        <div className="flex flex-wrap items-center gap-2">
            {items.map((item, index) => (
                <Fragment key={`${item.kind}-${item.text}-${index}`}>
                    {index > 0 ? (
                        <span className="h-1 w-1 rounded-full bg-black/20" />
                    ) : null}
                    <span
                        className={
                            item.kind === 'category'
                                ? 'text-[10px] font-bold tracking-widest opacity-60'
                                : 'text-[11px] opacity-60'
                        }
                    >
                        {item.text}
                    </span>
                </Fragment>
            ))}
        </div>
    );
}

import InputError from '@/Components/InputError';
import InputLabel from '@/Components/InputLabel';
import PrimaryButton from '@/Components/PrimaryButton';
import SimpleEditor from '@/Components/SimpleEditor';
import TextInput from '@/Components/TextInput';
import { Link, useForm } from '@inertiajs/react';
import { useState } from 'react';

export default function EventForm({
    event = null,
    categories = [],
    submitRoute,
    method = 'post',
}) {
    const [imagePreview, setImagePreview] = useState(event?.image_url || null);

    const { data, setData, post: submitForm, processing, errors } = useForm({
        event_category_id: event?.event_category_id || categories[0]?.id || '',
        title: event?.title || '',
        event_date: event?.event_date || '',
        location: event?.location || '',
        venue: event?.venue || '',
        image: null,
        remove_image: false,
        description: event?.description || '',
        status: event?.status || 'draft',
        seo_title: event?.seo_title || '',
        seo_description: event?.seo_description || '',
        _method: method === 'put' ? 'put' : 'post',
    });

    const submit = (e) => {
        e.preventDefault();
        submitForm(submitRoute, {
            forceFormData: true,
            preserveScroll: true,
        });
    };

    return (
        <form onSubmit={submit} className="grid gap-6 xl:grid-cols-[minmax(0,1fr)_320px]">
            <div className="space-y-6">
                <div className="rounded-[28px] border border-black/5 bg-white p-8 shadow-[0_12px_40px_-18px_rgba(0,0,0,0.15)]">
                    <div>
                        <InputLabel htmlFor="title" value="Title" />
                        <TextInput
                            id="title"
                            className="mt-2 block w-full"
                            value={data.title}
                            onChange={(e) => setData('title', e.target.value)}
                            placeholder="Verses & Vibes: Open Mic Night"
                        />
                        <InputError className="mt-2" message={errors.title} />
                    </div>

                    {event?.slug && (
                        <p className="mt-3 text-[13px] text-black/45">
                            Slug:{' '}
                            <span className="font-medium text-ink">{event.slug}</span>
                        </p>
                    )}

                    <div className="mt-6">
                        <InputLabel
                            htmlFor="event_category_id"
                            value="Event Category"
                        />
                        <select
                            id="event_category_id"
                            className="mt-2 w-full rounded-full border-black/10 bg-cream focus:border-blush focus:ring-blush"
                            value={data.event_category_id}
                            onChange={(e) =>
                                setData('event_category_id', e.target.value)
                            }
                        >
                            <option value="">Select category</option>
                            {categories.map((category) => (
                                <option key={category.id} value={category.id}>
                                    {category.title}
                                </option>
                            ))}
                        </select>
                        <InputError
                            className="mt-2"
                            message={errors.event_category_id}
                        />
                    </div>

                    <div className="mt-6">
                        <InputLabel htmlFor="event_date" value="Event Date" />
                        <TextInput
                            id="event_date"
                            type="date"
                            className="mt-2 block w-full"
                            value={data.event_date}
                            onChange={(e) =>
                                setData('event_date', e.target.value)
                            }
                        />
                        <InputError className="mt-2" message={errors.event_date} />
                    </div>

                    <div className="mt-6 grid gap-6 md:grid-cols-2">
                        <div>
                            <InputLabel htmlFor="location" value="Location" />
                            <TextInput
                                id="location"
                                className="mt-2 block w-full"
                                value={data.location}
                                onChange={(e) =>
                                    setData('location', e.target.value)
                                }
                                placeholder="Denver, CO"
                            />
                            <p className="mt-2 text-[12px] text-black/45">
                                Optional. Leave empty to hide on the website.
                            </p>
                            <InputError
                                className="mt-2"
                                message={errors.location}
                            />
                        </div>
                        <div>
                            <InputLabel htmlFor="venue" value="Venue" />
                            <TextInput
                                id="venue"
                                className="mt-2 block w-full"
                                value={data.venue}
                                onChange={(e) =>
                                    setData('venue', e.target.value)
                                }
                                placeholder="HQ Studio"
                            />
                            <p className="mt-2 text-[12px] text-black/45">
                                Optional. Leave empty to hide on the website.
                            </p>
                            <InputError
                                className="mt-2"
                                message={errors.venue}
                            />
                        </div>
                    </div>

                    <div className="mt-8">
                        <InputLabel htmlFor="description" value="Description" />
                        <div className="mt-2 overflow-visible rounded-2xl border border-black/10 bg-cream">
                            <SimpleEditor
                                id="description"
                                value={data.description}
                                onChange={(value) => setData('description', value)}
                            />
                        </div>
                        <InputError className="mt-2" message={errors.description} />
                    </div>
                </div>

                <div className="rounded-[28px] border border-black/5 bg-white p-8 shadow-[0_12px_40px_-18px_rgba(0,0,0,0.15)]">
                    <div className="text-[11px] font-bold uppercase tracking-[0.18em] text-black/40">
                        SEO
                    </div>
                    <p className="mt-2 text-[14px] text-black/55">
                        Optional search engine title and description.
                    </p>

                    <div className="mt-6">
                        <InputLabel htmlFor="seo_title" value="SEO Title" />
                        <TextInput
                            id="seo_title"
                            className="mt-2 block w-full"
                            value={data.seo_title}
                            onChange={(e) => setData('seo_title', e.target.value)}
                        />
                        <InputError className="mt-2" message={errors.seo_title} />
                    </div>

                    <div className="mt-6">
                        <InputLabel
                            htmlFor="seo_description"
                            value="SEO Description"
                        />
                        <textarea
                            id="seo_description"
                            rows={4}
                            className="mt-2 block w-full rounded-3xl border-black/10 bg-cream shadow-sm focus:border-blush focus:ring-blush"
                            value={data.seo_description}
                            onChange={(e) =>
                                setData('seo_description', e.target.value)
                            }
                        />
                        <InputError
                            className="mt-2"
                            message={errors.seo_description}
                        />
                    </div>
                </div>
            </div>

            <aside className="space-y-6">
                <div className="rounded-[28px] border border-black/5 bg-white p-6 shadow-[0_12px_40px_-18px_rgba(0,0,0,0.15)]">
                    <div className="text-[11px] font-bold uppercase tracking-[0.18em] text-black/40">
                        Publish
                    </div>

                    <div className="mt-5">
                        <InputLabel htmlFor="status" value="Status" />
                        <select
                            id="status"
                            className="mt-2 w-full rounded-full border-black/10 bg-cream focus:border-blush focus:ring-blush"
                            value={data.status}
                            onChange={(e) => setData('status', e.target.value)}
                        >
                            <option value="draft">Draft</option>
                            <option value="published">Published</option>
                        </select>
                        <InputError className="mt-2" message={errors.status} />
                    </div>

                    <div className="mt-6 flex flex-wrap gap-3">
                        <PrimaryButton disabled={processing}>
                            {event ? 'Update' : 'Publish'}
                        </PrimaryButton>
                        <Link
                            href={route('admin.events.index')}
                            className="inline-flex items-center justify-center rounded-full border border-black/10 bg-white px-6 py-3 text-[12px] font-bold uppercase tracking-wide text-ink"
                        >
                            Cancel
                        </Link>
                    </div>
                </div>

                <div className="rounded-[28px] border border-black/5 bg-white p-6 shadow-[0_12px_40px_-18px_rgba(0,0,0,0.15)]">
                    <InputLabel value="Image" />
                    <div className="mt-2 rounded-[22px] border border-dashed border-black/15 bg-cream p-5">
                        {imagePreview ? (
                            <img
                                src={imagePreview}
                                alt="Preview"
                                className="mx-auto mb-4 h-32 w-full rounded-2xl object-cover"
                            />
                        ) : (
                            <div className="mb-4 grid h-24 place-items-center font-hand text-[22px] text-black/40">
                                No image
                            </div>
                        )}
                        <input
                            type="file"
                            accept="image/*"
                            className="block w-full text-sm"
                            onChange={(e) => {
                                const file = e.target.files?.[0] || null;
                                setData('image', file);
                                setData('remove_image', false);
                                if (file) {
                                    setImagePreview(URL.createObjectURL(file));
                                }
                            }}
                        />
                        {imagePreview && (
                            <button
                                type="button"
                                className="mt-3 text-[12px] font-bold uppercase tracking-wide text-blush"
                                onClick={() => {
                                    setData('image', null);
                                    setData('remove_image', true);
                                    setImagePreview(null);
                                }}
                            >
                                Remove image
                            </button>
                        )}
                    </div>
                    <InputError className="mt-2" message={errors.image} />
                </div>
            </aside>
        </form>
    );
}

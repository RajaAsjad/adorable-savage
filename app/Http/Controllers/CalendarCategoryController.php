<?php

namespace App\Http\Controllers;

use App\Models\Event;
use App\Models\EventCategoryPost;
use Illuminate\Http\RedirectResponse;
use Inertia\Inertia;
use Inertia\Response;

class CalendarCategoryController extends Controller
{
    private const ALLOWED_SLUGS = ['music', 'wellness', 'community', 'education'];

    public function index(): Response
    {
        $posts = EventCategoryPost::query()
            ->published()
            ->whereHas('category', function ($query) {
                $query->published()->whereIn('slug', self::ALLOWED_SLUGS);
            })
            ->with('category:id,title,slug')
            ->orderBy('sort_order')
            ->orderByDesc('id')
            ->get()
            ->map(fn (EventCategoryPost $post) => [
                'id' => $post->id,
                'title' => $post->title,
                'slug' => $post->slug,
                'image_url' => $post->image_url,
                'video_url' => $post->video_url,
                'description' => $post->description,
            ])
            ->values()
            ->all();

        $events = Event::query()
            ->published()
            ->with(['category' => fn ($query) => $query->published()])
            ->whereHas('category', function ($query) {
                $query->published()->whereIn('slug', self::ALLOWED_SLUGS);
            })
            ->orderBy('event_date')
            ->orderBy('id')
            ->get()
            ->map(fn (Event $event) => [
                'id' => $event->id,
                'title' => $event->title,
                'slug' => $event->slug,
                'event_date' => $event->event_date?->format('Y-m-d'),
                'day' => $event->event_date?->format('d'),
                'month' => $event->event_date?->format('M'),
                'location' => $event->location,
                'venue' => $event->venue,
                'image_url' => $event->image_url,
                'description' => $event->description,
                'category_title' => $event->category?->title,
                'category_slug' => $event->category?->slug,
            ])
            ->values()
            ->all();

        return Inertia::render('Templates/CalendarCategory', [
            'category' => [
                'title' => 'Calendar',
                'heading' => 'COME FIND ME IRL',
                'slug' => 'calendar',
                'image_url' => null,
                'description' => 'See where The Adorable Savage is showing up next — from community gatherings and wellness experiences to music and special events.',
                'seo_title' => 'Calendar',
                'seo_description' => 'See where The Adorable Savage is showing up next.',
            ],
            'posts' => $posts,
            'events' => $events,
            'categories' => [],
        ]);
    }

    /**
     * Old category URLs redirect to the unified calendar page.
     */
    public function show(string $slug): RedirectResponse
    {
        return redirect()->route('calendar.index', [], 301);
    }
}

<?php

namespace App\Providers;

use App\Repositories\AvailableLanguageRepository;
use App\Repositories\BookRepository;
use App\Repositories\ChapterRepository;
use App\Repositories\CommentRepository;
use App\Repositories\CourseRepository;
use App\Repositories\Interfaces\AvailableLanguageRepositoryInterface;
use App\Repositories\Interfaces\BookRepositoryInterface;
use App\Repositories\Interfaces\ChapterRepositoryInterface;
use App\Repositories\Interfaces\CommentRepositoryInterface;
use App\Repositories\Interfaces\CourseRepositoryInterface;
use App\Repositories\Interfaces\LanguageRepositoryInterface;
use App\Repositories\Interfaces\PostRepositoryInterface;
use App\Repositories\Interfaces\ReactionRepositoryInterface;
use App\Repositories\Interfaces\RuleRepositoryInterface;
use App\Repositories\Interfaces\SuggestionRepositoryInterface;
use App\Repositories\Interfaces\TokenRepositoryInterface;
use App\Repositories\Interfaces\UserRepositoryInterface;
use App\Repositories\Interfaces\VisitRepositoryInterface;
use App\Repositories\Interfaces\VoiceRepositoryInterface;
use App\Repositories\Interfaces\VoteOptionRepositoryInterface;
use App\Repositories\Interfaces\VoteRepositoryInterface;
use App\Repositories\Interfaces\WordTranslationRepositoryInterface;
use App\Repositories\LanguageRepository;
use App\Repositories\PostRepository;
use App\Repositories\ReactionRepository;
use App\Repositories\RuleRepository;
use App\Repositories\SuggestionRepository;
use App\Repositories\TokenRepository;
use App\Repositories\UserRepository;
use App\Repositories\VisitRepository;
use App\Repositories\VoiceRepository;
use App\Repositories\VoteOptionRepository;
use App\Repositories\VoteRepository;
use App\Repositories\WordTranslationRepository;
use App\Services\Interfaces\PrometheusServiceInterface;
use App\Services\PrometheusService;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        $this->app->bind(CourseRepositoryInterface::class, CourseRepository::class);
        $this->app->bind(UserRepositoryInterface::class, UserRepository::class);
        $this->app->bind(TokenRepositoryInterface::class, TokenRepository::class);
        $this->app->bind(LanguageRepositoryInterface::class, LanguageRepository::class);
        $this->app->bind(WordTranslationRepositoryInterface::class, WordTranslationRepository::class);
        $this->app->bind(PostRepositoryInterface::class, PostRepository::class);
        $this->app->bind(AvailableLanguageRepositoryInterface::class, AvailableLanguageRepository::class);
        $this->app->bind(PrometheusServiceInterface::class, PrometheusService::class);
        $this->app->bind(VisitRepositoryInterface::class, VisitRepository::class);
        $this->app->bind(SuggestionRepositoryInterface::class, SuggestionRepository::class);
        $this->app->bind(ReactionRepositoryInterface::class, ReactionRepository::class);
        $this->app->bind(VoteRepositoryInterface::class, VoteRepository::class);
        $this->app->bind(VoteOptionRepositoryInterface::class, VoteOptionRepository::class);
        $this->app->bind(VoiceRepositoryInterface::class, VoiceRepository::class);
        $this->app->bind(CommentRepositoryInterface::class, CommentRepository::class);
        $this->app->bind(BookRepositoryInterface::class, BookRepository::class);
        $this->app->bind(ChapterRepositoryInterface::class, ChapterRepository::class);
        $this->app->bind(RuleRepositoryInterface::class, RuleRepository::class);
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        RateLimiter::for('api', function () {
            return Limit::perMinute(500)->by(request()->header('X-Real-IP'));
        });
    }
}

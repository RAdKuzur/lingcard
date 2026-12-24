package userService

import (
	"context"
	"lingcard-go/dictionaries/role"
	"lingcard-go/dictionaries/word"
	"lingcard-go/dto/profile"
	"lingcard-go/dto/request"
	"lingcard-go/models/user"
	"lingcard-go/repositories/courseRepository"
	"lingcard-go/repositories/userRepository"
	"lingcard-go/repositories/wordTranslationRepository"
	"sync"
)

type UserService struct {
	userRepository            *userRepository.UserRepository
	courseRepository          *courseRepository.CourseRepository
	wordTranslationRepository *wordTranslationRepository.WordTranslationRepository
}

func New(userRepository *userRepository.UserRepository, courseRepository *courseRepository.CourseRepository, wordTranslationRepository *wordTranslationRepository.WordTranslationRepository) *UserService {
	return &UserService{
		userRepository:            userRepository,
		courseRepository:          courseRepository,
		wordTranslationRepository: wordTranslationRepository,
	}
}

func (s *UserService) Profile(ctx context.Context) (profile.ProfileDTO, error) {
	var (
		wg                    sync.WaitGroup
		countWordTranslations int
		learningWords         int
		learnedWords          int
		errMu                 sync.Mutex
		firstErr              error
	)
	usr := ctx.Value("User").(user.User)
	rl := role.RoleDictionary{}.Get(usr.Role)
	courses, err := s.courseRepository.GetCoursesByStatus(usr.ID, []int{word.LEARNING, word.LEARNED})
	if err != nil {
		return profile.ProfileDTO{}, err
	}
	wordTranslationIDs := make([]int, len(courses))
	for i, course := range courses {
		wordTranslationIDs[i] = course.WordTranslationID
	}

	setErr := func(err error) {
		if err == nil {
			return
		}
		errMu.Lock()
		if firstErr == nil {
			firstErr = err
		}
		errMu.Unlock()
	}

	wg.Add(3)

	go func() {
		defer wg.Done()
		v, err := s.wordTranslationRepository.CountNewWords(
			usr.BaseLanguageID, usr.TargetLanguageID, wordTranslationIDs,
		)
		if err != nil {
			setErr(err)
			return
		}
		countWordTranslations = v
	}()

	go func() {
		defer wg.Done()
		v, err := s.courseRepository.CountUserStats(usr.ID, word.LEARNING)
		if err != nil {
			setErr(err)
			return
		}
		learningWords = v
	}()

	go func() {
		defer wg.Done()
		v, err := s.courseRepository.CountUserStats(usr.ID, word.LEARNED)
		if err != nil {
			setErr(err)
			return
		}
		learnedWords = v
	}()

	wg.Wait()

	if firstErr != nil {
		return profile.ProfileDTO{}, firstErr
	}
	return profile.ProfileDTO{
		Username:         usr.Name,
		Role:             rl,
		BaseLanguageID:   usr.BaseLanguageID,
		TargetLanguageID: usr.TargetLanguageID,
		NoneWords:        countWordTranslations,
		LearningWords:    learningWords,
		LearnedWords:     learnedWords,
	}, nil
}

func (s *UserService) Update(ctx context.Context, dto request.ProfileUpdateDTO) error {
	usr := ctx.Value("User").(user.User)
	err := s.userRepository.Update(usr.ID, dto)
	if err != nil {
		return err
	}
	return nil
}

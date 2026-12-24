package transfers

import (
	"lingcard-go/dictionaries/post"
	"log"
	"time"

	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0005_init_post_dataset",
		ToTransfer: true,
		Up:         upInitPostDataset,
	})
}

const statusPostApproved = post.APPROVED

type postRow struct {
	Content      string
	Title        string
	LanguageCode string
	Address      string
}

var postsData = []postRow{
	{
		Content:      "Всем привет! Рады сообщить, что LingCard открыт для всех желающих изучать языки разных стран. Если интересующего вас языка нет, сообщите нам или проголосуйте за его добавление.",
		Title:        "Стартуем!",
		LanguageCode: "ru",
		Address:      "Россия",
	},
	{
		Content:      "Барлығына сәлем! LingCard түрлі елдердің тілдерін үйренгісі келетіндердің бәріне ашық екенін хабарлауға қуаныштымыз. Егер сізді қызықтыратын тіл жоқ болса, бізге хабарлаңыз немесе оны қосуды дауыстап қолдаңыз.",
		Title:        "Бастаймыз!",
		LanguageCode: "kk",
		Address:      "Қазақстан",
	},
	{
		Content:      "Hello everyone! We are happy to announce that LingCard is now open to everyone who wants to learn languages from different countries. If your language of interest is not available, let us know or vote for its addition.",
		Title:        "We're starting!",
		LanguageCode: "en",
		Address:      "United Kingdom",
	},
	{
		Content:      "¡Hola a todos! Nos complace anunciar que LingCard está abierto para todos aquellos que quieran aprender idiomas de diferentes países. Si tu idioma de interés no está disponible, infórmanos o vota por su inclusión.",
		Title:        "¡Empezamos!",
		LanguageCode: "es",
		Address:      "España",
	},
	{
		Content:      "Bonjour à tous! Nous sommes ravis d'annoncer que LingCard est ouvert à tous ceux qui souhaitent apprendre des langues de différents pays. Si votre langue d'intérêt n'est pas disponible, faites-le nous savoir ou votez pour son ajout.",
		Title:        "Nous commençons!",
		LanguageCode: "fr",
		Address:      "France",
	},
	{
		Content:      "Hallo zusammen! Wir freuen uns, bekannt zu geben, dass LingCard für alle geöffnet ist, die Sprachen aus verschiedenen Ländern lernen möchten. Wenn Ihre gewünschte Sprache nicht verfügbar ist, teilen Sie uns dies mit oder stimmen Sie für deren Hinzufügung ab.",
		Title:        "Wir starten!",
		LanguageCode: "de",
		Address:      "Deutschland",
	},
	{
		Content:      "Olá a todos! Temos o prazer de anunciar que o LingCard está aberto para todos aqueles que desejam aprender idiomas de diferentes países. Se o seu idioma de interesse não estiver disponível, informe-nos ou vote para adicioná-lo.",
		Title:        "Estamos começando!",
		LanguageCode: "pt",
		Address:      "Portugal",
	},
	{
		Content:      "大家好！我们很高兴地宣布，LingCard向所有想学习不同国家语言的人开放。如果您感兴趣的语言尚未提供，请告诉我们或投票支持添加。",
		Title:        "我们开始了！",
		LanguageCode: "zh",
		Address:      "中国",
	},
	{
		Content:      "皆さん、こんにちは！LingCardが様々な国の言語を学びたいすべての方に開放されたことをお知らせできることを嬉しく思います。ご興味のある言語が利用できない場合は、お知らせいただくか、追加に投票してください。",
		Title:        "スタートします！",
		LanguageCode: "ja",
		Address:      "日本",
	},
	{
		Content:      "여러분 안녕하세요! LingCard가 다양한 국가의 언어를 배우고자 하는 모든 분들에게 개방되었음을 알리게 되어 기쁩니다. 관심 있는 언어가 제공되지 않는 경우 저희에게 알려주시거나 추가에 투표해 주세요.",
		Title:        "시작합니다!",
		LanguageCode: "ko",
		Address:      "한국",
	},
	{
		Content:      "مرحباً بالجميع! يسعدنا أن نعلن أن LingCard مفتوح للجميع الراغبين في تعلم لغات من مختلف البلدان. إذا كانت لغتك المفضلة غير متوفرة، أخبرنا بذلك أو صوت لإضافتها.",
		Title:        "نحن نبدأ!",
		LanguageCode: "ar",
		Address:      "السعودية",
	},
}

func upInitPostDataset(db *gorm.DB) error {
	var userID int64
	if err := db.Raw("SELECT id FROM users WHERE name = ? LIMIT 1", "LingCard").Scan(&userID).Error; err != nil {
		return err
	}
	if userID == 0 {
		return errUserNotFound("LingCard")
	}

	rows, err := db.Raw("SELECT id, code FROM languages").Rows()
	if err != nil {
		return err
	}
	defer rows.Close()

	langByCode := make(map[string]int64)
	for rows.Next() {
		var id int64
		var code string
		if err := rows.Scan(&id, &code); err != nil {
			return err
		}
		langByCode[code] = id
	}
	if err := rows.Err(); err != nil {
		return err
	}

	now := time.Now()
	query := `INSERT INTO posts (content, date, title, language_id, user_id, address, status, views_count, likes_count, dislikes_count, created_at, updated_at) VALUES `
	args := make([]any, 0, len(postsData)*12)

	for i, p := range postsData {
		langID, ok := langByCode[p.LanguageCode]
		if !ok {
			log.Printf("Предупреждение: язык %s не найден, пропускаю пост %q", p.LanguageCode, p.Title)
			continue
		}
		if i > 0 && len(args) > 0 {
			query += ","
		}
		query += "(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
		args = append(args,
			p.Content,
			now,
			p.Title,
			langID,
			userID,
			p.Address,
			statusPostApproved,
			0,
			0,
			0,
			now,
			now,
		)
	}

	if len(args) == 0 {
		return nil
	}

	return db.Exec(query, args...).Error
}

func errUserNotFound(name string) error {
	return &userNotFoundError{name: name}
}

type userNotFoundError struct {
	name string
}

func (e *userNotFoundError) Error() string {
	return "пользователь с именем " + e.name + " не найден"
}

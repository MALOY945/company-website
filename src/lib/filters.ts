export type FilterOption = {
  label: string;
  keywords: string[];
};

export type FilterGroup = {
  id: string;
  title: string;
  options: FilterOption[];
};

export const FILTER_GROUPS: FilterGroup[] = [
  {
    id: 'price',
    title: 'Цена',
    options: [],
  },
  {
    id: 'manufacturer',
    title: 'Производитель',
    options: [
      { label: 'MPets', keywords: ['mpets'] },
      { label: 'MPS', keywords: ['mps'] },
      { label: 'PetBiology', keywords: ['petbiology'] },
      { label: 'VIC', keywords: ['vic'] },
      { label: 'АВАРД AWARD', keywords: ['авард', 'award'] },
      { label: 'Агроветзащита (АВЗ)', keywords: ['агроветзащита', 'авз'] },
      { label: 'Айда Гулять', keywords: ['айда гулять'] },
      { label: 'Альпийские луга', keywords: ['альпийские луга'] },
      { label: 'Альфа Пет (Alpha Pet)', keywords: ['альфа пет', 'alpha pet'] },
      { label: 'Анимал Плей (Animal Play)', keywords: ['анимал плей', 'animal play'] },
      { label: 'Аписенна (Apicenna)', keywords: ['аписенна', 'apicenna'] },
      { label: 'Астрафарм', keywords: ['астрафарм'] },
      { label: 'Барсик', keywords: ['барсик'] },
      { label: 'Беафар (Beaphar)', keywords: ['беафар', 'beaphar'] },
      { label: 'Бест Диннер (Best Dinner)', keywords: ['бест диннер', 'best dinner'] },
      { label: 'Блитц (Blitz)', keywords: ['блитц', 'blitz'] },
      { label: 'ВАЛТА (Valta)', keywords: ['валта', 'valta'] },
      { label: 'Бруксфилд (Brooksfield)', keywords: ['бруксфилд', 'brooksfield'] },
      { label: 'Буффало (Mr.Buffalo)', keywords: ['буффало', 'mr.buffalo'] },
      { label: 'Вака (Vaka)', keywords: ['вака', 'vaka'] },
      { label: 'Ван онли (One Only)', keywords: ['ван онли', 'one only'] },
      { label: 'Ванпи (Wanpy)', keywords: ['ванпи', 'wanpy'] },
      { label: 'Веда (Veda)', keywords: ['веда'] },
      { label: 'Верный Друг', keywords: ['верный друг'] },
      { label: 'Вискас (Whiskas)', keywords: ['вискас', 'whiskas'] },
      { label: 'Виталайн (Vitaline)', keywords: ['виталайн', 'vitaline'] },
      { label: 'Гамма', keywords: ['гамма'] },
      { label: 'Гигви (GiGwi)', keywords: ['гигви', 'gigwi'] },
      { label: 'Грандорф (Grandorf)', keywords: ['грандорф', 'grandorf'] },
      { label: 'Грин Кьюзин (Green Qzin)', keywords: ['грин кьюзин', 'green qzin'] },
      { label: 'Грин Форт (GreenFort)', keywords: ['грин форт', 'greenfort'] },
      { label: 'Деревенские лакомства', keywords: ['деревенские лакомства'] },
      { label: 'Догман', keywords: ['догман'] },
      { label: 'Дарэлл', keywords: ['дарэлл', 'darell'] },
      { label: 'Доктор Зоо', keywords: ['доктор зоо'] },
      { label: "Доктор Клаудер (Dr.Clauder's)", keywords: ['доктор клаудер', "dr.clauder"] },
      { label: 'Дримис (Dreamies)', keywords: ['дримис', 'dreamies'] },
      { label: 'Дуня Догуш', keywords: ['дуня догуш'] },
      { label: 'ЗВЕРЬЕ МОЕ', keywords: ['зверье мое'] },
      { label: 'Зилли (Zilli)', keywords: ['зилли', 'zilli'] },
      { label: 'Зооник', keywords: ['зооник'] },
      { label: 'ЗооРинг (ZOORING)', keywords: ['зооринг', 'zooring'] },
      { label: 'Золотой Кот', keywords: ['золотой кот'] },
      { label: 'Зооэкспресс (Zooexpress)', keywords: ['зооэкспресс', 'zooexpress'] },
      { label: 'Ив Сан Бернар (Iv San Bernard)', keywords: ['ив сан бернар', 'iv san bernard'] },
      { label: 'Инаба (Inaba)', keywords: ['инаба', 'inaba'] },
      { label: 'КАПА', keywords: ['капа'] },
      { label: 'КРКА ФАРМА', keywords: ['крка фарма'] },
      { label: "КЭТС ЧОЙС (Cat's choice)", keywords: ['кэтс чойс', "cat's choice", 'cats choice'] },
      { label: 'Карни KARNI', keywords: ['карни', 'karni'] },
      { label: 'Керамикарт', keywords: ['керамикарт'] },
      { label: 'Кикикат (Kikikat)', keywords: ['кикикат', 'kikikat'] },
      { label: 'Китекэт (Kitekat)', keywords: ['китекэт', 'kitekat'] },
      { label: 'Клан (Clan)', keywords: ['клан', 'clan'] },
      { label: 'Клини (Cliny)', keywords: ['клини', 'cliny'] },
      { label: 'Когтедралка', keywords: ['когтедралка'] },
      { label: 'Коллар (Collar)', keywords: ['коллар', 'collar'] },
      { label: 'Компонент (Conponent Biotechnologies)', keywords: ['компонент', 'conponent'] },
      { label: 'Котяра', keywords: ['котяра'] },
      { label: 'Крафтия', keywords: ['крафтия'] },
      { label: 'Кузя', keywords: ['кузя'] },
      { label: 'Кэт Стэп (Cat Step)', keywords: ['кэт стэп', 'cat step'] },
      { label: "Кэтс Бэст (Cat's Best)", keywords: ["кэтс бэст", "cat's best"] },
      { label: "Кэтс Вайт (Cat's White)", keywords: ["кэтс вайт", "cat's white", 'cats white'] },
      { label: 'Кэтс Меню (Cats Menu)', keywords: ['кэтс меню', 'cats menu'] },
      { label: 'Лайна', keywords: ['лайна'] },
      { label: 'Макар (Makar)', keywords: ['макар', 'makar'] },
      { label: 'МарлиМолли (Marly&Molly)', keywords: ['марлимолли', 'marly&molly', 'marly molly'] },
      { label: 'МИКРО-ПЛЮС', keywords: ['микро-плюс'] },
      { label: 'Мидвест (MidWest)', keywords: ['мидвест', 'midwest'] },
      { label: 'Милорд (Milord)', keywords: ['милорд', 'milord'] },
      { label: 'Мистер Кранч (Mr.Kranch)', keywords: ['мистер кранч', 'mr.kranch'] },
      { label: 'Мистер Фреш (Mr. Fresh)', keywords: ['мистер фреш', 'mr. fresh'] },
      { label: 'Мнямс', keywords: ['мнямс'] },
      { label: 'Модерна (Moderna)', keywords: ['модерна', 'moderna'] },
      { label: 'Монж (Monge)', keywords: ['монж', 'monge'] },
      { label: 'НПФ Исследовательский Центр', keywords: ['исследовательский центр'] },
      { label: 'Натур Тэйбл (Natures Table)', keywords: ['натур тэйбл', 'natures table'] },
      { label: "Нейчерс Миракл (Nature's Miracle)", keywords: ['нейчерс миракл', "nature's miracle"] },
      { label: 'Неотерика (Neoterica)', keywords: ['неотерика', 'neoterica'] },
      { label: 'Нобби (Nobby)', keywords: ['нобби', 'nobby'] },
      { label: 'Ночной охотник', keywords: ['ночной охотник'] },
      { label: 'Нямтория', keywords: ['нямтория'] },
      { label: 'Органик Чойс (Organic Choice)', keywords: ['органик чойс', 'organic choice'] },
      { label: 'Оригинал Чойс (Original Choice)', keywords: ['оригинал чойс', 'original choice'] },
      { label: 'Падован (Padovan)', keywords: ['падован', 'padovan'] },
      { label: 'Перфект Фит (Perfect Fit)', keywords: ['перфект фит', 'perfect fit'] },
      { label: 'Петс Браш (Pets Brush)', keywords: ['петс браш', 'pets brush'] },
      { label: 'Петстейдж (Petstages)', keywords: ['петстейдж', 'petstages'] },
      { label: 'Петтрик (Pettric)', keywords: ['петтрик', 'pettric'] },
      { label: 'Пи Пи Бент (Pi-Pi Bent)', keywords: ['пи-пи бент', 'pi-pi bent'] },
      { label: 'Полидекс (Polidex)', keywords: ['полидекс', 'polidex'] },
      { label: 'Премьер (Premier)', keywords: ['премьер'] },
      { label: 'Претти Кэт (Pretty Cat)', keywords: ['претти кэт', 'pretty cat'] },
      { label: 'Протексин (Protexin)', keywords: ['протексин', 'protexin'] },
      { label: 'Пурина Про План (Pro Plan)', keywords: ['про план', 'pro plan', 'пурина'] },
      { label: 'Пусси Кэт (Pussy Cat)', keywords: ['пусси кэт', 'pussy cat'] },
      { label: 'ПэтСтар (PetStar)', keywords: ['петстар', 'petstar', 'пэтстар', 'пэт стар'] },
      { label: 'Пушок', keywords: ['пушок'] },
      { label: 'Пчелодар', keywords: ['пчелодар'] },
      { label: 'Ранова (Ranova)', keywords: ['ранова', 'ranova'] },
      { label: 'Релаксивет (Relaxivet)', keywords: ['релаксивет', 'relaxivet'] },
      { label: 'Родные Корма', keywords: ['родные корма'] },
      { label: 'Родные Места', keywords: ['родные места'] },
      { label: 'Рольф Клаб (Rolf Club 3D)', keywords: ['рольф клаб', 'rolf club'] },
      { label: 'Роял Канин (Royal Canin)', keywords: ['роял канин', 'royal canin'] },
      { label: 'СВ', keywords: ['св'] },
      { label: 'Савик (Savic)', keywords: ['савик', 'savic'] },
      { label: 'Санди (Sandy)', keywords: ['санди', 'sandy'] },
      { label: 'СиСиКэт', keywords: ['сисикэт'] },
      { label: 'Сириус (Sirius)', keywords: ['сириус', 'sirius'] },
      { label: 'Счастливые лапки', keywords: ['счастливые лапки'] },
      { label: 'Тамачи (Tamachi)', keywords: ['тамачи', 'tamachi'] },
      { label: 'Тедди Петс (Teddy Pets)', keywords: ['тедди петс', 'teddy pets'] },
      { label: 'ТерриториЯ', keywords: ['территория'] },
      { label: 'Тит Бит (Tit Bit)', keywords: ['тит бит', 'tit bit'] },
      { label: 'Saival (Сайвал)', keywords: ['сайвал', 'saival'] },
      { label: 'SuperDesign', keywords: ['superdesign', 'супердизайн'] },
      { label: 'Топ Вет', keywords: ['топ вет'] },
      { label: 'Травинка-витаминка', keywords: ['травинка'] },
      { label: 'Трикси (Trixie)', keywords: ['трикси', 'trixie'] },
      { label: 'Триол (Triol)', keywords: ['триол', 'triol'] },
      { label: 'Тру Тач (True Touch)', keywords: ['тру тач', 'true touch'] },
      { label: 'ФАВЕТ (FAWET)', keywords: ['фавет', 'fawet'] },
      { label: 'ФОКСИ (FOXIE)', keywords: ['фокси', 'foxie'] },
      { label: 'Фармакс', keywords: ['фармакс'] },
      { label: 'Фармина (Farmina)', keywords: ['фармина', 'farmina'] },
      { label: 'ФилГуд (FeelGood)', keywords: ['филгуд', 'feelgood'] },
      { label: 'Фитокальцевит', keywords: ['фитокальцевит'] },
      { label: 'Флекси (Flexi)', keywords: ['флекси', 'flexi'] },
      { label: 'Флорида (Florida)', keywords: ['флорида', 'florida'] },
      { label: 'Фурминатор (Furminator)', keywords: ['фурминатор', 'furminator'] },
      { label: 'ХОУМФИШ (HOMEFISH)', keywords: ['хоумфиш', 'homefish'] },
      { label: 'Хаген (Hagen)', keywords: ['хаген', 'hagen'] },
      { label: 'Хакасе Арекусу (Hakase Arekkusu)', keywords: ['хакасе', 'hakase'] },
      { label: 'Хантер (Hunter)', keywords: ['хантер', 'hunter'] },
      { label: 'Хелвет', keywords: ['хелвет'] },
      { label: 'Хельметекс (Helmetex Pets)', keywords: ['хельметекс', 'helmetex'] },
      { label: 'Химола (khimola)', keywords: ['химола', 'khimola'] },
      { label: 'Хоум Кэт (Homecat)', keywords: ['хоум кэт', 'homecat'] },
      { label: 'Хоум Пэт (Home Pet)', keywords: ['хоум пэт', 'home pet'] },
      { label: 'Хэллоу Пэт (Hello Pet)', keywords: ['хэллоу пэт', 'hello pet'] },
      { label: 'Хэппи Кэт (Happy Cat)', keywords: ['хэппи кэт', 'happy cat'] },
      { label: 'Четвероногий Гурман', keywords: ['четвероногий гурман'] },
      { label: 'Чистотел', keywords: ['чистотел'] },
      { label: 'Чистые Лапки', keywords: ['чистые лапки'] },
      { label: 'Чистый Хвост', keywords: ['чистый хвост'] },
      { label: 'Шеба (Sheba)', keywords: ['шеба', 'sheba'] },
      { label: 'ЭНСО (ENSO)', keywords: ['энсо', 'enso'] },
      { label: 'Эдель Кэт (Edel Cat)', keywords: ['эдель кэт', 'edel cat'] },
      { label: 'Эланко (Elanco)', keywords: ['эланко', 'elanco'] },
      { label: 'Энтерозоо', keywords: ['энтерозоо'] },
      { label: 'Эукануба (Eukanuba)', keywords: ['эукануба', 'eukanuba'] },
    ],
  },
  {
    id: 'age',
    title: 'Возраст',
    options: [
      { label: 'взрослые', keywords: ['взросл', 'adult'] },
      { label: 'все', keywords: ['все', 'all'] },
      { label: 'котята', keywords: ['котят', 'kitten'] },
      { label: 'пожилые 7+', keywords: ['7+', 'пожил', 'senior', 'старше 7'] },
    ],
  },
  {
    id: 'composition',
    title: 'Состав',
    options: [
      { label: 'злаки', keywords: ['злак'] },
      { label: 'мясо', keywords: ['мясо', 'говядин', 'телятин'] },
      { label: 'птица', keywords: ['птиц', 'куриц', 'индей', 'утк', 'перепел'] },
      { label: 'рыба', keywords: ['рыб', 'тунец', 'лосос', 'форел', 'камбал', 'горбуш'] },
      { label: 'с морепродуктами', keywords: ['креветк', 'краб', 'гребешок', 'кальмар', 'осьминог', 'кацуо', 'ширасу', 'лобстер', 'морской гребешок'] },
      { label: 'с овощами', keywords: ['овощ', 'тыкв', 'морков', 'цукини'] },
      { label: 'с фруктами', keywords: ['фрукт', 'яблок'] },
      { label: 'с ягодами', keywords: ['ягод', 'клюкв', 'брусник'] },
      { label: 'сыр, творог', keywords: ['сыр', 'творог'] },
      { label: 'холистический', keywords: ['холистик', 'holistic'] },
    ],
  },
  {
    id: 'needs',
    title: 'Особые потребности',
    options: [
      { label: 'активные', keywords: ['активн'] },
      { label: 'беззерновые, низкозерновые', keywords: ['беззернов', 'низкозернов', 'grain-free', 'no grain'] },
      { label: 'вывод шерсти', keywords: ['вывод шерсти', 'шерсти', 'hairball', 'комки шерсти'] },
      { label: 'гипоаллергенный', keywords: ['гипоаллерг', 'hypoallerg'] },
      { label: 'диетический', keywords: ['диет', 'diet'] },
      { label: 'для беременных и кормящих', keywords: ['беремен', 'кормящ'] },
      { label: 'домашние', keywords: ['домашн', 'indoor', 'помещен'] },
      { label: 'красивая шерсть', keywords: ['шерст', 'skin', 'hair & skin', 'hair and skin', 'блеск шерсти'] },
      { label: 'малоподвижный образ жизни', keywords: ['малоподвиж', 'стерилиз', 'sterilised', 'castrated'] },
      { label: 'повседневный', keywords: ['повседневн', 'daily'] },
      { label: 'породные', keywords: ['пород', 'breed'] },
      { label: 'при ожирении, контроль веса', keywords: ['ожирен', 'вес', 'weight', 'appetite control'] },
      { label: 'привередливые', keywords: ['привередлив', 'fussy', 'savor'] },
      { label: 'профилактика МКБ', keywords: ['мкб', 'urinary', 'мочекам'] },
      { label: 'профилактика заболеваний ОД системы', keywords: ['сустав', 'chondro', 'опорно-двигат'] },
      { label: 'профилактика полости рта', keywords: ['полости рта', 'dental', 'зуб'] },
      { label: 'профилактика почечных заболеваний', keywords: ['почечн', 'renal', 'kidney'] },
      { label: 'стерилизованные', keywords: ['стерилиз', 'sterilised', 'castrated'] },
      { label: 'чувствительная кожа', keywords: ['чувствительн.*кож', 'skin care', 'sensitive skin'] },
      { label: 'чувствительное пищеварение', keywords: ['чувствительн.*пищевар', 'digestive', 'gastro', 'жкт'] },
    ],
  },
  {
    id: 'vet',
    title: 'Ветеринарные корма',
    options: [
      { label: 'лечение МКБ', keywords: ['urinary', 'мкб', 'мочекам', 'струвит'] },
      { label: 'лечение жкт', keywords: ['gastrointestinal', 'гастроинтестинал', 'жкт', 'пищевар'] },
      { label: 'при аллергии, непереносимость', keywords: ['аллерг', 'неперенос', 'hypoallerg'] },
      { label: 'при заболевании кожи, шерсти', keywords: ['derm', 'кожи', 'шерсти', 'skin'] },
      { label: 'при заболевании печени', keywords: ['печен', 'hepatic', 'liver'] },
      { label: 'при заболевании полости рта', keywords: ['полости рта', 'dental', 'зуб'] },
      { label: 'при заболевании почек', keywords: ['почеч', 'renal', 'kidney'] },
      { label: 'при нарушениях пищеварения', keywords: ['пищевар', 'digestive', 'gastro'] },
      { label: 'при сахарном диабете', keywords: ['диабет', 'diabetic'] },
      { label: 'при сердечной недостаточности', keywords: ['сердеч', 'cardiac', 'heart'] },
    ],
  },
  {
    id: 'packaging',
    title: 'Упаковка',
    options: [
      { label: 'консервы (ж/б банка)', keywords: ['консерв', 'ж/б', 'банк'] },
      { label: 'ламистер', keywords: ['ламистер', 'lamister'] },
      { label: 'пакет', keywords: ['пакет', 'пак'] },
      { label: 'пауч', keywords: ['пауч', 'pouch'] },
    ],
  },
  {
    id: 'form',
    title: 'Форма выпуска',
    options: [
      { label: 'Волокна', keywords: ['волокон', 'волокн'] },
      { label: 'Гранулы', keywords: ['гранул'] },
      { label: 'Желе', keywords: ['желе'] },
      { label: 'Кусочки', keywords: ['кускоч', 'кусочки', 'ломтик'] },
      { label: 'Паштет', keywords: ['паштет', 'пате'] },
      { label: 'Соус', keywords: ['соус', 'подлив'] },
      { label: 'Суфле / мусс', keywords: ['суфле', 'мусс', 'mousse'] },
    ],
  },
  {
    id: 'petSize',
    title: 'Размер питомца',
    options: [
      { label: 'Для всех', keywords: ['всех', 'all'] },
      { label: 'Для крупных пород', keywords: ['крупных пород', 'крупн'] },
    ],
  },
  {
    id: 'litterType',
    title: 'Туалеты (лотки) для кошек',
    options: [
      { label: 'для котят', keywords: ['котят'] },
      { label: 'закрытый', keywords: ['закрыт'] },
      { label: 'открытый', keywords: ['открыт'] },
      { label: 'с бортом', keywords: ['бортом', 'борт'] },
      { label: 'с сеткой', keywords: ['сетк'] },
      { label: 'угловой', keywords: ['углов'] },
    ],
  },
  {
    id: 'litterFiller',
    title: 'Наполнители для туалета',
    options: [
      { label: 'впитывающие', keywords: ['впитыва'] },
      { label: 'для котят', keywords: ['котят'] },
      { label: 'древесные', keywords: ['древесн'] },
      { label: 'комкующиеся', keywords: ['комкующ'] },
      { label: 'растительные (соевые, кукурузные)', keywords: ['растител', 'тофу', 'соев', 'кукурузн', 'подсолнеч', 'льнян'] },
      { label: 'с ароматом', keywords: ['аромат', 'ароматизиров'] },
      { label: 'силикагелевые', keywords: ['силикагел', 'силикагелев'] },
    ],
  },
  {
    id: 'shampoo',
    title: 'Шампуни',
    options: [
      { label: 'гипоаллергенный', keywords: ['гипоаллерг'] },
      { label: 'для густой шерсти', keywords: ['густой'] },
      { label: 'для длинной шерсти', keywords: ['длинношерст', 'длинн.*шерст'] },
      { label: 'для короткой шерсти', keywords: ['коротк.*шерст'] },
      { label: 'для котят', keywords: ['котят'] },
      { label: 'лечебный', keywords: ['лечебн', 'дерматолог', 'противогрибк'] },
      { label: 'отбеливающий', keywords: ['отбелива'] },
      { label: 'против запаха', keywords: ['запах'] },
      { label: 'противопаразитарный', keywords: ['паразит', 'блох', 'клещ'] },
      { label: 'распутывающий', keywords: ['распутыв', 'антиколтун', 'колтун'] },
      { label: 'сухой', keywords: ['сухой', 'dry'] },
    ],
  },
  {
    id: 'brushType',
    title: 'Вид щеток',
    options: [
      { label: 'для густой шерсти', keywords: ['густой'] },
      { label: 'для длинной шерсти', keywords: ['длинн.*шерст'] },
      { label: 'для короткой шерсти', keywords: ['коротк.*шерст'] },
      { label: 'для одежды и мебели', keywords: ['одежд', 'мебел'] },
    ],
  },
  {
    id: 'toys',
    title: 'Игрушки для кошек',
    options: [
      { label: 'дразнилки', keywords: ['дразнилк', 'удочк'] },
      { label: 'звуковые', keywords: ['звуков', 'пищащ'] },
      { label: 'интерактивные', keywords: ['интерактив'] },
      { label: 'мышки', keywords: ['мышк'] },
      { label: 'мячики', keywords: ['мяч'] },
      { label: 'с кошачьей мятой', keywords: ['мят', 'кошачьей мят'] },
      { label: 'треки', keywords: ['трек'] },
      { label: 'туннели', keywords: ['туннел'] },
    ],
  },
  {
    id: 'scratcher',
    title: 'Вид когтеточек',
    options: [
      { label: 'картонные', keywords: ['картон'] },
      { label: 'ковролиновые', keywords: ['ковролин'] },
      { label: 'комплексы с домиками', keywords: ['комплекс', 'домик'] },
      { label: 'настенные', keywords: ['настенн'] },
      { label: 'сизалевые', keywords: ['сизал'] },
      { label: 'столбик', keywords: ['столбик'] },
    ],
  },
  {
    id: 'carrier',
    title: 'Вид переносок',
    options: [
      { label: 'пластиковые', keywords: ['пластик', 'металлическ.*дверц'] },
      { label: 'сумки', keywords: ['сумк'] },
    ],
  },
  {
    id: 'bowlType',
    title: 'Вид мисок',
    options: [
      { label: 'бамбуковые', keywords: ['бамбук'] },
      { label: 'двойные', keywords: ['двойн'] },
      { label: 'керамические', keywords: ['керамическ'] },
      { label: 'металлические', keywords: ['металлич'] },
      { label: 'пластиковые', keywords: ['пластик'] },
    ],
  },
];

export type FilterState = {
  priceMin: number | null;
  priceMax: number | null;
  selected: Record<string, string[]>;
};

export const EMPTY_FILTER_STATE: FilterState = {
  priceMin: null,
  priceMax: null,
  selected: {},
};

export function matchesFilters(
  text: string,
  manufacturer: string | undefined,
  price: number | null,
  state: FilterState
): boolean {
  if (price !== null) {
    if (state.priceMin !== null && price < state.priceMin) return false;
    if (state.priceMax !== null && price > state.priceMax) return false;
  }

  const haystack = `${text} ${manufacturer ?? ''}`.toLowerCase();

  for (const group of FILTER_GROUPS) {
    const selected = state.selected[group.id];
    if (!selected || selected.length === 0) continue;

    if (group.id === 'manufacturer') {
      const manuLower = (manufacturer ?? '').toLowerCase();
      const matched = selected.some((label) => {
        const opt = group.options.find((o) => o.label === label);
        if (!opt) return false;
        return opt.keywords.some((kw) => manuLower.includes(kw));
      });
      if (!matched) return false;
      continue;
    }

    const matched = selected.some((label) => {
      const opt = group.options.find((o) => o.label === label);
      if (!opt) return false;
      return opt.keywords.some((kw) => {
        if (kw.includes('.*')) {
          return new RegExp(kw).test(haystack);
        }
        return haystack.includes(kw);
      });
    });
    if (!matched) return false;
  }

  return true;
}

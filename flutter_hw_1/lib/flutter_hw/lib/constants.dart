import 'package:flutter/material.dart';

// ЦВЕТА ПРИЛОЖЕНИЯ

const Color bgColor = Color(0xFFF8F4FC);
const Color cardColor = Color(0xFFF0E8F8);
const Color lilacColor = Color(0xFFDCCBED);
const Color mainColor = Color(0xFF795B98);
const Color textColor = Color(0xFF59446F);

// МОДЕЛЬ КНИГИ

class Book {
  final String title;
  final String author;
  final String annotation;
  final String assetPath;

  const Book({
    required this.title,
    required this.author,
    required this.annotation,
    required this.assetPath,
  });

 
}

// СПИСОК КНИГ

const List<Book> books = [
  Book(
    title: 'Маленький принц',
    author: 'Антуан де Сент-Экзюпери',
    assetPath: 'images/mal.jpeg',
    annotation:
        'Философская сказка о маленьком путешественнике, '
        'который открывает для себя дружбу, любовь и '
        'настоящую ценность человеческих отношений.',
  ),
  Book(
    title: 'Гордость и предубеждение',
    author: 'Джейн Остин',
    assetPath: 'images/ost.jpeg',
    annotation:
        'История Элизабет Беннет и мистера Дарси, '
        'в которой чувства сталкиваются с предрассудками, '
        'общественными ожиданиями и гордостью.',
  ),
  Book(
    title: 'Великий Гэтсби',
    author: 'Фрэнсис Скотт Фицджеральд',
    assetPath: 'images/vel.jpeg',
    annotation:
        'История загадочного миллионера Джея Гэтсби, '
        'его мечты о любви и попытки вернуть прошлое '
        'на фоне роскошной жизни Америки.',
  ),
  Book(
    title: 'Гарри Поттер и философский камень',
    author: 'Дж. К. Роулинг',
   assetPath: 'images/har.jpeg',
    annotation:
        'Одиннадцатилетний Гарри узнаёт, что он волшебник, '
        'и отправляется учиться в Хогвартс, где его ждут '
        'дружба, тайны и удивительные приключения.',
  ),
  Book(
    title: 'Хоббит',
    author: 'Дж. Р. Р. Толкин',
    assetPath: 'images/hob.jpeg',
    annotation:
        'Бильбо Бэггинс отправляется в неожиданное '
        'путешествие вместе с гномами, чтобы вернуть '
        'их сокровища, охраняемые драконом.',
  ),
  Book(
    title: 'Алхимик',
    author: 'Пауло Коэльо',
    assetPath: 'images/al.jpeg',
    annotation:
        'Пастух Сантьяго отправляется на поиски сокровищ '
        'и постепенно понимает, что путь к мечте '
        'не менее важен, чем сама цель.',
  ),
  Book(
    title: '1984',
    author: 'Джордж Оруэлл',
    assetPath: 'images/1984.jpeg',
    annotation:
        'Антиутопия о мире тотального контроля, '
        'где Большой Брат следит за каждым человеком, '
        'а свобода мысли становится опасностью.',
  ),
  Book(
    title: 'Преступление и наказание',
    author: 'Фёдор Достоевский',
    assetPath: 'images/dost.jpeg',
    annotation:
        'История Родиона Раскольникова, который пытается '
        'оправдать свой поступок собственной теорией '
        'и сталкивается с муками совести.',
  ),
  Book(
    title: 'Убить пересмешника',
    author: 'Харпер Ли',
    assetPath: 'images/kill.jpeg',
    annotation:
        'История глазами девочки Скаут о справедливости, '
        'предрассудках, доброте и взрослении '
        'в американском маленьком городке.',
  ),
  Book(
    title: 'Джейн Эйр',
    author: 'Шарлотта Бронте',
    assetPath: 'images/br.jpeg',
    annotation:
        'История сироты Джейн, которая проходит через '
        'испытания и ищет любовь, независимость '
        'и право самостоятельно выбирать свою судьбу.',
  ),
];
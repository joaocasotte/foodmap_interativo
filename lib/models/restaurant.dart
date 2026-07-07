import 'package:flutter/material.dart';

class Restaurant {
  final String name;
  final String category;
  final String emoji;
  final double rating;
  final int reviewsCount;
  final String time;
  final String priceAvg;
  final String distance;
  final Color photoColor;
  final String address;
  final String hours;
  final bool freeDelivery;
  final List<MenuItemModel> menu;
  final List<ReviewModel> reviews;

  const Restaurant({
    required this.name,
    required this.category,
    required this.emoji,
    required this.rating,
    required this.reviewsCount,
    required this.time,
    required this.priceAvg,
    required this.distance,
    required this.photoColor,
    required this.address,
    required this.hours,
    required this.freeDelivery,
    required this.menu,
    required this.reviews,
  });
}

class MenuItemModel {
  final String emoji;
  final String name;
  final String description;
  final String price;

  const MenuItemModel({
    required this.emoji,
    required this.name,
    required this.description,
    required this.price,
  });
}

class ReviewModel {
  final String author;
  final String timeAgo;
  final int stars;
  final String text;

  const ReviewModel({
    required this.author,
    required this.timeAgo,
    required this.stars,
    required this.text,
  });
}

/// Dados mockados (o enunciado não exige integração com backend).
class RestaurantData {
  static final List<Restaurant> all = [
    Restaurant(
      name: 'La Bella Pizza',
      category: 'Italiana',
      emoji: '🍕',
      rating: 4.8,
      reviewsCount: 320,
      time: '25 min',
      priceAvg: 'R\$35 médio',
      distance: '0,3 km',
      photoColor: const Color(0xFFFDBA74),
      address: 'Rua dos Sabores, 42',
      hours: 'Aberto agora · fecha às 23h',
      freeDelivery: true,
      menu: const [
        MenuItemModel(
          emoji: '🍕',
          name: 'Pizza Margherita',
          description: 'Molho de tomate, mozzarella fresca',
          price: 'R\$42',
        ),
        MenuItemModel(
          emoji: '🍝',
          name: 'Fettuccine Alfredo',
          description: 'Creme, parmesão e ervas finas',
          price: 'R\$48',
        ),
      ],
      reviews: const [
        ReviewModel(
          author: 'Maria S.',
          timeAgo: 'há 2 dias',
          stars: 5,
          text:
              'A melhor pizza de UXtopia! Massa fininha e recheio generoso. Voltarei sempre!',
        ),
        ReviewModel(
          author: 'João P.',
          timeAgo: 'há 5 dias',
          stars: 4,
          text:
              'Ótima comida e ambiente aconchegante. Só o tempo de espera foi um pouco longo.',
        ),
      ],
    ),
    Restaurant(
      name: 'Sushi Imperial',
      category: 'Japonesa',
      emoji: '🍣',
      rating: 4.9,
      reviewsCount: 210,
      time: '35 min',
      priceAvg: 'R\$60 médio',
      distance: '0,6 km',
      photoColor: const Color(0xFFBBF7D0),
      address: 'Avenida Kaizen, 128',
      hours: 'Aberto agora · fecha às 22h',
      freeDelivery: false,
      menu: const [
        MenuItemModel(
          emoji: '🍣',
          name: 'Combo Sashimi',
          description: '12 peças variadas do dia',
          price: 'R\$55',
        ),
        MenuItemModel(
          emoji: '🍱',
          name: 'Temaki Salmão',
          description: 'Salmão fresco, cream cheese, cebolinha',
          price: 'R\$28',
        ),
      ],
      reviews: const [
        ReviewModel(
          author: 'Carla T.',
          timeAgo: 'há 1 dia',
          stars: 5,
          text: 'Peixe fresquíssimo e atendimento impecável. Recomendo muito!',
        ),
      ],
    ),
    Restaurant(
      name: 'Green Bowl',
      category: 'Saudável',
      emoji: '🥗',
      rating: 4.7,
      reviewsCount: 98,
      time: '15 min',
      priceAvg: 'R\$28 médio',
      distance: '0,3 km',
      photoColor: const Color(0xFFD1FAE5),
      address: 'Praça das Ervas, 9',
      hours: 'Aberto agora · fecha às 21h',
      freeDelivery: true,
      menu: const [
        MenuItemModel(
          emoji: '🥗',
          name: 'Bowl Proteico',
          description: 'Frango grelhado, quinoa, legumes',
          price: 'R\$32',
        ),
      ],
      reviews: const [
        ReviewModel(
          author: 'Rafael M.',
          timeAgo: 'há 3 dias',
          stars: 5,
          text: 'Comida leve e saborosa, super recomendo para o dia a dia.',
        ),
      ],
    ),
    Restaurant(
      name: 'Burger & Co',
      category: 'Hambúrguer',
      emoji: '🍔',
      rating: 4.5,
      reviewsCount: 150,
      time: '20 min',
      priceAvg: 'R\$32 médio',
      distance: '0,7 km',
      photoColor: const Color(0xFFFEF3C7),
      address: 'Alameda dos Grelhados, 77',
      hours: 'Aberto agora · fecha às 00h',
      freeDelivery: true,
      menu: const [
        MenuItemModel(
          emoji: '🍔',
          name: 'Cheeseburger Duplo',
          description: 'Dois blends, queijo cheddar, molho especial',
          price: 'R\$36',
        ),
      ],
      reviews: const [
        ReviewModel(
          author: 'Bianca L.',
          timeAgo: 'há 4 dias',
          stars: 4,
          text: 'Hambúrguer suculento, mas as batatas poderiam ser mais crocantes.',
        ),
      ],
    ),
    Restaurant(
      name: 'Taco Loco',
      category: 'Mexicana',
      emoji: '🌮',
      rating: 4.6,
      reviewsCount: 87,
      time: '30 min',
      priceAvg: 'R\$30 médio',
      distance: '1,1 km',
      photoColor: const Color(0xFFFEE2E2),
      address: 'Travessa Picante, 15',
      hours: 'Aberto agora · fecha às 23h30',
      freeDelivery: false,
      menu: const [
        MenuItemModel(
          emoji: '🌮',
          name: 'Trio de Tacos',
          description: 'Carne, frango e vegetariano',
          price: 'R\$29',
        ),
      ],
      reviews: const [
        ReviewModel(
          author: 'Pedro A.',
          timeAgo: 'há 1 semana',
          stars: 5,
          text: 'Temperos autênticos, parece que fui direto ao México!',
        ),
      ],
    ),
  ];
}

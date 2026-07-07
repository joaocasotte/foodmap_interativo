# FoodMap — App Flutter (Trabalho: Transformando ideias em aplicativos com Flutter)

App de restaurantes ("FoodMap") implementado em Flutter a partir do protótipo do Figma,
com 5 telas navegáveis e interativas.

## Telas implementadas

1. **Splash / Onboarding** — logo, tagline, cards de funcionalidades, indicador de progresso e botões de ação.
2. **Home** — busca, chips de filtro por categoria, seção "Em destaque" e "Perto de você", favoritar restaurantes.
3. **Detalhe do restaurante** — fotos, tags, avaliação, cardápio com botão de adicionar, avaliações de usuários.
4. **Mapa** — mapa estilizado com pins interativos, filtros e preview do restaurante selecionado.
5. **Reserva** — calendário, seleção de horário, contador de pessoas e resumo da reserva com confirmação.

Além disso: shell com bottom navigation (Home, Explorar, Pedidos, Favoritos, Perfil).

## Como rodar

1. Instale o [Flutter SDK](https://docs.flutter.dev/get-started/install) (canal stable).
2. Descompacte este projeto e, no terminal, entre na pasta:
   ```bash
   cd foodmap_flutter
   ```
3. Baixe as dependências:
   ```bash
   flutter pub get
   ```
4. Rode em um emulador/dispositivo (ou Chrome, para testar rápido):
   ```bash
   flutter run
   ```
   ou, para rodar no navegador:
   ```bash
   flutter run -d chrome
   ```

## Estrutura do projeto

```
lib/
 ├─ main.dart                # Entry point + rotas
 ├─ app_colors.dart          # Paleta de cores e estilos (baseados no Figma)
 ├─ models/
 │   └─ restaurant.dart      # Modelos de dados + mock de restaurantes
 └─ screens/
     ├─ splash_screen.dart       # Tela 1
     ├─ main_shell.dart          # Shell com bottom navigation
     ├─ home_screen.dart         # Tela 2
     ├─ detail_screen.dart       # Tela 3
     ├─ map_screen.dart          # Tela 4
     ├─ reservation_screen.dart  # Tela 5
     └─ placeholder_screen.dart  # Abas extras (Pedidos/Favoritos/Perfil)
```

## Observações

- Não há integração com backend (conforme o enunciado, isso não é cobrado).
- Os dados dos restaurantes são mockados em `lib/models/restaurant.dart` —
  fique à vontade para trocar nomes, fotos e cardápios pelos do seu protótipo real do Figma.
- Ícones/fotos usam emojis para simplicidade; se quiser, troque por `Image.asset`
  com fotos reais dos restaurantes (adicione os arquivos em `assets/` e declare no `pubspec.yaml`).
- O app usa `Navigator.push` / `Navigator.pop` para navegação e `SnackBar` para feedback visual
  (adicionar item ao cardápio, confirmar reserva, etc), como pedido no enunciado.

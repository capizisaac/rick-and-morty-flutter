import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_application_1/models/caracter.dart';
import 'package:flutter_application_1/services/api_services.dart';
import 'package:flutter_application_1/widgets/character_card.dart';

void main() {
  group('Pruebas Unitarias - Modelo Character y ApiService', () {
    // Prueba Unitaria 1: Serialización y deserialización del modelo
    test('Character.fromJson y toJson conservan todos los atributos', () {
      final jsonMap = {
        'id': 1,
        'name': 'Rick Sanchez',
        'status': 'Alive',
        'species': 'Human',
        'gender': 'Male',
        'origin': {'name': 'Earth (C-137)'},
        'location': {'name': 'Citadel of Ricks'},
        'episode': ['ep1', 'ep2'],
        'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
      };

      final character = Character.fromJson(jsonMap);
      final reconstructed = Character.fromJson(character.toJson());

      expect(character.name, 'Rick Sanchez');
      expect(character.episodeCount, 2);
      expect(character, equals(reconstructed));
    });

    // Prueba Unitaria 2: Respuesta exitosa HTTP 200 con MockClient
    test('fetchCharacters devuelve lista de personajes cuando HTTP es 200', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          json.encode({
            'results': [
              {
                'id': 2,
                'name': 'Morty Smith',
                'status': 'Alive',
                'species': 'Human',
                'gender': 'Male',
                'origin': {'name': 'unknown'},
                'location': {'name': 'Earth'},
                'episode': ['ep1'],
                'image': 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
              }
            ]
          }),
          200,
        );
      });

      final service = ApiService(client: mockClient);
      final characters = await service.fetchCharacters(query: 'Morty');

      expect(characters.length, 1);
      expect(characters.first.name, 'Morty Smith');
    });

    // Prueba Unitaria 3: Manejo de respuesta HTTP 404 (sin resultados)
    test('fetchCharacters devuelve lista vacía cuando HTTP es 404', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"error": "There is nothing here"}', 404);
      });

      final service = ApiService(client: mockClient);
      final characters = await service.fetchCharacters(query: 'PersonajeInexistente');

      expect(characters, isEmpty);
    });
  });

  group('Prueba de Widget - CharacterCard', () {
    // Prueba de Widget 1: Renderizado de datos e interacción de favorito
    testWidgets('CharacterCard muestra nombre, especie y responde al toque de favorito',
        (WidgetTester tester) async {
      bool toggled = false;
      final testCharacter = Character(
        id: 1,
        name: 'Summer Smith',
        status: 'Alive',
        species: 'Human',
        image: '',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CharacterCard(
              character: testCharacter,
              isFavorite: false,
              onFavoriteToggle: () => toggled = true,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Summer Smith'), findsOneWidget);
      expect(find.text('Alive - Human'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pump();

      expect(toggled, isTrue);
    });
  });
}
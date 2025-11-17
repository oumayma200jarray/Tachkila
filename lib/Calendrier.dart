import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart'; // Package calendrier
import 'package:intl/intl.dart'; //  Pour formater les dates facilement

class Calendrier extends StatefulWidget {
  const Calendrier({Key? key}) : super(key: key);

  @override
  State<Calendrier> createState() => _CalendrierState();
}

class _CalendrierState extends State<Calendrier> {
  DateTime _selectedDate = DateTime.now(); // Date actuellement sélectionnée
  DateTime _focusedDay = DateTime.now(); // Date affichée dans le calendrier


  // Stockage des réservations : DateTime -> liste de créneaux
  final Map<DateTime, List<String>> _bookings = {};

  // Formater une date pour l'affichage humain (ex: 2025-08-14)
  String formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  // Ajoute ou supprime un créneau pour la date sélectionnée
  void _toggleBooking(String slot) {
    // Normalise la date (ignore l'heure) pour éviter les doublons
    final DateTime day = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);
    final list = _bookings.putIfAbsent(day, () => []);

    if (list.contains(slot)) {
      list.remove(slot); // Supprimer si déjà réservé
    } else {
      list.add(slot); // Ajouter si libre
    }
    setState(() {}); // Rafraîchir l'affichage
  }

  final _startCtrl = TextEditingController();
  final _endCtrl = TextEditingController();

  // Affiche un sélecteur d'heure et met à jour le champ texte
  Future<void> _pickTime(TextEditingController ctrl) async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) ctrl.text = t.format(context);
  }

  @override
  void dispose() {
    _startCtrl.dispose();
    _endCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calendrier')),
      body: Column(
        children: [
          // TableCalendar 
          TableCalendar(
            firstDay: DateTime.now().subtract(const Duration(days: 365)),
            lastDay: DateTime.now().add(const Duration(days: 365 * 2)),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(day, _selectedDate),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDate = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            calendarFormat: CalendarFormat.month,
            startingDayOfWeek: StartingDayOfWeek.monday,
            headerStyle: const HeaderStyle(formatButtonVisible: false),

            // Marque les jours avec événements
            eventLoader: (day) {
              // Normaliser la date (évite les problèmes d'heure)
              final normalizedDay = DateTime(day.year, day.month, day.day);
              return _bookings[normalizedDay] ?? [];
            },
          ),

          //  Affichage de la date sélectionnée 
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.event_available),
                const SizedBox(width: 8),
                Text(
                  'Créneaux du ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          //  Sélecteurs d'heures 
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _startCtrl,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Début',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.access_time),
                  ),
                  onTap: () => _pickTime(_startCtrl),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _endCtrl,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Fin',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.access_time),
                  ),
                  onTap: () => _pickTime(_endCtrl),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          //  Bouton Réserver 
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              minimumSize: const Size(200, 50),
            ),
            onPressed: () {
              // Exemple : réserver un créneau fixe (08:00 - 09:00) pour la démo
              _toggleBooking('08:00 - 09:00');
            },
            child: const Text('Réserver', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

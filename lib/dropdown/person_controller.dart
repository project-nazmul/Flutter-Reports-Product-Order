import 'package:get/get.dart';
import 'package:reports/dropdown/person_model.dart';

class PersonController extends GetxController {
  // Mock Data List
  final List<PersonModel> allPersons = [
    PersonModel(id: 1, name: 'John Doe', address: '123 Main St, New York', phone: '+1-555-0101', country: 'USA', occupation: 'Software Engineer'),
    PersonModel(id: 2, name: 'Jane Smith', address: '456 Oak Ave, London', phone: '+44-20-7946', country: 'UK', occupation: 'Doctor'),
    PersonModel(id: 3, name: 'Ali Khan', address: '789 Pine Rd, Dhaka', phone: '+880-171-1234', country: 'Bangladesh', occupation: 'Teacher'),
    PersonModel(id: 4, name: 'Maria Garcia', address: '321 Elm St, Madrid', phone: '+34-91-123', country: 'Spain', occupation: 'Architect'),
  ];

  // Reactive variable to store the currently selected person
  var selectedPerson = Rxn<PersonModel>();

  // Function to set selected data
  void selectPerson(PersonModel person) {
    selectedPerson.value = person;
  }

  // Function to clear selection
  void clearSelection() {
    selectedPerson.value = null;
  }

  // Function to print the selected data
  void printSelectedData() {
    if (selectedPerson.value != null) {
      final p = selectedPerson.value!;
      print('--- Selected Person Details ---');
      print('ID: ${p.id}');
      print('Name: ${p.name}');
      print('Address: ${p.address}');
      print('Phone: ${p.phone}');
      print('Country: ${p.country}');
      print('Occupation: ${p.occupation}');
      print('-------------------------------');

      Get.snackbar('Success', 'Data printed to console!', snackPosition: SnackPosition.BOTTOM);
    } else {
      print('Error: No person selected!');
      Get.snackbar('Error', 'Please select a person first.', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
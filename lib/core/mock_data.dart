import '../models/machine.dart';

class MockData {
  static List<Machine> machines = [
    Machine(
      id: "1",
      name: "Trator John Deere 5075E",
      category: "Trator",
      imageUrl: "https://picsum.photos/200?1",
    ),
    Machine(
      id: "2",
      name: "Colheitadeira Case IH 8250",
      category: "Colheitadeira",
      imageUrl: "https://picsum.photos/200?2",
    ),
    Machine(
      id: "3",
      name: "Pulverizador Jacto Uniport 3030",
      category: "Pulverizador",
      imageUrl: "https://picsum.photos/200?3",
    ),
  ];
}

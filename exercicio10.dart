void main() {
  Set<int> a = {1, 2, 3, 4, 5};
  Set<int> b = {4, 5, 6, 7, 8};

  print(a.union(b));
  print(a.intersection(b));
  print(a.difference(b));
  
  bool tem3 = a.contains(3);
  print('3 está no conjunto A? $tem3');
}
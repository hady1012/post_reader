import 'package:flutter_test/flutter_test.dart';
import 'package:post_reader/post.dart';

void main() {
  test('Post.fromJson and toJson', () {
    final post = Post.fromJson({
      'userId': 1,
      'id': 7,
      'title': 'Hello',
      'body': 'World',
    });
    expect(post.id, 7);
    expect(post.title, 'Hello');
    expect(post.toJson(), {'userId': 1, 'title': 'Hello', 'body': 'World'});
  });
}

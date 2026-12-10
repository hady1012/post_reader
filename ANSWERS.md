# Lab answers (draft: rewrite in your own words before submitting)

1. **Why `Future<List<Post>>` and not `List<Post>`?**
   The network call takes time. If the function returned `List<Post>` directly it would have to block until the server replied, which would freeze the UI. A `Future` is a promise that the list will arrive later, so the app keeps running while it waits.

2. **What if `fetchPosts()` is called inside `build()`?**
   `build()` runs many times (every setState, rotation, hot reload). Each time it would send a new HTTP request and create a new Future, so the screen would keep flashing back to the spinner and the server gets spammed. That's why the future is created once in `initState`.

3. **What does `jsonDecode` return for `/posts`, and why `Post.fromJson`?**
   It returns a `List<dynamic>` whose items are `Map<String, dynamic>`. These are untyped, so a typo like `item['titel']` only fails at run time. `Post.fromJson` converts each map into a typed `Post` object, so the compiler checks field names and types for us.

4. **Which three states must FutureBuilder handle?**
   Waiting (show a spinner), error (show the message and a Retry button), and done with data (show the list).

5. **GET → 200, POST → 201. Difference?**
   200 OK means the request succeeded and the response holds the data we asked for. 201 Created means the request succeeded *and* a new resource was created on the server (here, the post with id 101).

6. **Why is it unsafe to put an AI API key in the app's code?**
   Anyone who downloads the app can decompile it and extract the key, then use it on your account and bill. If it's committed to Git it also leaks to everyone with access to the repo. Real apps keep the key on their own backend and the app talks to that backend instead.

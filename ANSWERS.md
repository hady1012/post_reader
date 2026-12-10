# Lab answers

**1. Why does `fetchPosts()` return `Future<List<Post>>` and not `List<Post>`?**
Getting data from the internet takes time. A `Future` means "the list will arrive later", so the app keeps running and the screen doesn't freeze while it waits. If it returned `List<Post>` directly, the app would have to stop and wait.

**2. What would happen if you called `fetchPosts()` inside `build()`?**
`build()` runs many times: on every `setState`, screen rotation or hot reload. Each time it would send a new request, so the app would keep showing the spinner and send too many requests to the server. That's why the request starts once in `initState()`.

**3. What does `jsonDecode` return for `/posts`, and why do we need `Post.fromJson`?**
It returns a `List<dynamic>`, where each item is a `Map<String, dynamic>`. Maps have no types, so a mistake like `post['titel']` only shows up when the app runs. `Post.fromJson` turns each map into a typed `Post` object, so the compiler catches mistakes before the app runs.

**4. Which three states must `FutureBuilder` handle?**
- **Waiting:** show a loading spinner.
- **Error:** show the error message and a Retry button.
- **Data:** show the list of posts.

**5. GET succeeded with 200, POST with 201. What is the difference?**
`200 OK` means the request worked and the server sent back the data we asked for. `201 Created` means the request worked and the server also created something new, here a post with id 101.

**6. Why is it unsafe to put an AI API key inside the app's code?**
Anyone can download the app, open it up and find the key. They could then use it and you'd pay for their usage. If it's committed to Git, everyone who can see the repo can see it too. Real apps keep the key on their own server, and the app talks to that server.

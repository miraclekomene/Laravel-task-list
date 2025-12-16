<?php
use App\Http\Requests\TaskRequest;
use App\Models\Task;
use illuminate\Http\Response;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});


// class Task
// {
//   public function __construct(
//     public int $id,
//     public string $title,
//     public string $description,
//     public ?string $long_description,
//     public bool $completed,
//     public string $created_at,
//     public string $updated_at
//   ) {
//   }
// }

// $tasks = [
//   new Task(
//     1,
//     'Buy groceries',
//     'Task 1 description',
//     'Task 1 long description',
//     false,
//     '2023-03-01 12:00:00',
//     '2023-03-01 12:00:00'
//   ),
//   new Task(
//     2,
//     'Sell old stuff',
//     'Task 2 description',
//     null,
//     false,
//     '2023-03-02 12:00:00',
//     '2023-03-02 12:00:00'
//   ),
//   new Task(
//     3,
//     'Learn programming',
//     'Task 3 description',
//     'Task 3 long description',
//     true,
//     '2023-03-03 12:00:00',
//     '2023-03-03 12:00:00'
//   ),
//   new Task(
//     4,
//     'Take dogs for a walk',
//     'Task 4 description',
//     null,
//     false,
//     '2023-03-04 12:00:00',
//     '2023-03-04 12:00:00'
//   ),
// ];

Route::get('/', function () {
    return redirect()->route('task.index');
});

Route::get('/tasks', function ()  {
    return view('index', [
        // 'tasks' => \App\Models\Task::all(),
        // 'tasks' => \App\Models\Task::latest()->get(), // Fetch tasks ordered by creation date descending
        // 'tasks' => Task::latest()->get(), // Fetch tasks ordered by creation date descending
        // 'tasks' => \App\Models\Task::latest()->where('is_completed', true)->get(),

        // with pagination
        'tasks' => Task::latest()->paginate(), // default 15 tasks per page
        // 'tasks' => Task::latest()->paginate(5), // 5 tasks per page
    ]);
})->name('task.index');

// CREATE FORM PAGE
Route::view('/tasks/create', 'create')->name('task.create');// Form to create a new task this comes first to avoid conflict with /tasks/{id} route

//UPDATE FORM PAGE
// Route::get('/tasks/{id}/edit', function ($id)  {

//     return view('edit', [
//         'task' => Task::findOrFail($id)
//     ]);
// })->name('task.edit');
// OR using Route Model Binding
Route::get('/tasks/{task}/edit', function (Task $task)  { // Route Model Binding
    return view('edit', [
        'task' => $task,
    ]);
})->name('task.edit'); // Using Route Model Binding

// READ
// Route::get('/tasks/{id}', function ($id)  {

//     return view('show', [
//         // 'task' => \App\Models\Task::find($id)
//         'task' => Task::findOrFail($id) // Using findOrFail to handle non-existing IDs or pages
//     ]);
// })->name('task.show');
// OR using Route Model Binding
Route::get('/tasks/{task}', function (Task $task)  {

    return view('show', [
        'task' => $task,
    ]);
})->name('task.show');

// CREATE
// Route::post('/tasks', function (Request $request) {
//OR using Form Request Validation
Route::post('/tasks', function (TaskRequest $request) {
    // dump and die the request data
    // dd('we have reached the store route');
    // dd($request->all()); // Display all incoming request data for debugging or data fields

    // $data = $request->validate([
    //     'title' => 'required|max:255',
    //     'description' => 'required|max:500',
    //     'long_description' => 'required',
    // ]);

    // OR using Form Request Validation
    // $data = $request->validated();
    // // $task = \App\Models\Task::create($data);
    // $task = new Task;
    // $task->title = $data['title'];
    // $task->description = $data['description'];
    // $task->long_description = $data['long_description'];
    // $task->is_completed = false; // new tasks are not completed by default
    // $task->save();

    // OR more concise way
    $task = Task::create($request->validated());

    // redirect to another page
    // return redirect()->route('task.show', ['id' => $task->id])
    return redirect()->route('task.show', ['task' => $task->id])
        ->with('success', 'Task created successfully!'); // Flash message to indicate success
})->name('task.store');


// UPDATE
// Route::put('/tasks/{id}', function (Request $request, $id) {
//     $data = $request->validate([
//         'title' => 'required|max:255',
//         'description' => 'required|max:500',
//         'long_description' => 'required',
//     ]);
//     $task = Task::findOrFail($id);
//     $task->title = $data['title'];
//     $task->description = $data['description'];
//     $task->long_description = $data['long_description'];
//     $task->save();

//     return redirect()->route('task.show', ['id'=> $task->id])
//         ->with('success', 'Task updated successfully!');
// })->name('task.update');

// OR using Route Model Binding
// Route::put('/tasks/{task}', function (Request $request, Task $task) {
// OR using Form Request Validation
Route::put('/tasks/{task}', function (TaskRequest $request, Task $task) {
    // $data = $request->validate([
    //     'title' => 'required|max:255',
    //     'description' => 'required|max:500',
    //     'long_description' => 'required',
    // ]);

    // OR using Form Request Validation
    // $data = $request->validated();
    // $task->title = $data['title'];
    // $task->description = $data['description'];
    // $task->long_description = $data['long_description'];
    // $task->save();

    // OR more concise way
    $task->update($request->validated());

    // return redirect()->route('task.show', ['id'=> $task->id])
    return redirect()->route('task.show', ['task'=> $task->id])
        ->with('success', 'Task updated successfully!');
})->name('task.update');

// DELETE
// Route::delete('/tasks/{id}', function (Request $request, $id) {
//     $task = Task::findOrFail($id);
//     $task->delete();

//     return redirect()->route('task.index')
//         ->with('success', 'Task deleted successfully!');
// })->name('task.delete');

// OR using Route Model Binding
Route::delete('/tasks/{task}', function (Request $request, Task $task) {
    $task->delete();
    return redirect()->route('task.index')
        ->with('success', 'Task deleted successfully!');
})->name('task.delete');


Route::put('/tasks/{task}/toggle-complete', function (Task $task) {
    // $task->is_completed = !$task->is_completed;
    // $task->save();

    // OR using the model method
    $task->toggleComplete();

    return redirect()->back()
        ->with('success', 'Task Updated successfully!');
})->name('task.toggleComplete');

// Route::put('/tasks/{id}/toggle-complete', function (Request $request, $id) {
//     $task = Task::findOrFail($id);
//     $task->is_completed = !$task->is_completed;
//     $task->save();

//     return redirect()->route('task.index')
//         ->with('success', 'Task completion status toggled successfully!');
// })->name('task.toggleComplete');

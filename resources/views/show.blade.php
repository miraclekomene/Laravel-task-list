@extends('layouts.app')

@section('title', $task->title)

@section('content')
<div class="mb-4">
    {{-- go back --}}
    <a href="{{ route('task.index') }}" class="link">
        ← Back to Tasks Lists
    </a>
</div>
<p class="mb-4 text-slate-700">
    {{ $task->description }}
</p>

@if ($task->long_description)
    <p class="mb-4 text-slate-700">
        {{ $task->long_description }}
    </p>
@endif
<p class="mb-4 text-sm text-slate-500">
    Created {{ $task->created_at->diffForHumans() }} • Updated {{ $task->updated_at->diffForHumans() }}
</p>

{{-- <div>
    Status: {{ $task->is_completed ? 'Completed' : 'Not Completed' }}
</div> --}}
{{-- OR  --}}
<p class="mb-4">
    Status:
    @if ($task->is_completed)
      <span class="font-medium text-green-500">Completed</span>
    @else
      <span class="font-medium text-red-500">Not completed</span>
    @endif
</p>
{{-- edit --}}
<div class="flex gap-2">
    <a href="{{ route('task.edit', ['task' => $task->id]) }}" class="btn">
        Edit Task
    </a>
    {{-- OR this which works with default primary key --}}
    {{-- <a href="{{ route('task.edit', ['task' => $task]) }}">Edit Task</a> --}}

    {{-- toggle complete form and button --}}
    <form action="{{ route('task.toggleComplete', ['task' => $task->id]) }}" method="post">
        {{-- OR this which works with default primary key --}}
        {{-- <form action="{{ route('task.toggleComplete', ['task' => $task]) }}" method="post"> --}}
        @csrf
        {{-- @method('PATCH') --}}
        @method('PUT')
        <button type="submit" class="btn">
            {{ $task->is_completed ? 'Mark as Incomplete' : 'Mark as Complete' }}
        </button>
    </form>

    {{-- delete form and button --}}
    <form action="{{ route('task.delete', ['task' => $task->id]) }}" method="post">
        {{-- OR this which works with default primary key --}}
        {{-- <form action="{{ route('task.delete', ['task' => $task]) }}" method="post"> --}}
        @csrf
        @method('DELETE')
        <button type="submit" class="btn">Delete Task</button>
    </form>
</div>
@endsection

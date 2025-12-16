@extends('layouts.app')

@section('title', 'The list of tasks')

@section('content')
<nav class="mb-4">
    {{-- add task --}}
    <a href="{{ route('task.create') }}" class="link">Add New Task</a>
</nav>

Hello i am blade template
{{-- My name is {{ $name }} and I am {{ $age }} years old. --}}
{{-- @isset($name)
    <p>Your name is set. {{ $name }}</p>
@endisset --}}


{{-- <div> --}}
    {{-- @if(count($tasks))
        <div>There are Tasks!</div>
        @foreach($tasks as $task)
            <div>
                {{ $task -> title }}
            </div>
        @endforeach
    @else
        <div>No Tasks Found!</div>
    @endif
    <hr> --}}

    {{-- using forelse --}}
    @forelse($tasks as $task)
        <div>
            {{-- {{ $task -> title }} --}}
            {{-- <a href="{{ route('task.show',['id' => $task->id]) }}">{{ $task->title }}</a> --}}
            {{-- OR using Route Model Binding --}}
            <a href="{{ route('task.show', ['task' => $task->id]) }}" @class(['font-medium', 'line-through' => $task->is_completed])>
                {{ $task->title }}
            </a>
        </div>
    @empty
        <div>No Tasks Found using forelse!</div>
    @endforelse

    @if($tasks->count())
        <nav class="mt-4">
            {{-- Pagination Links --}}
            {{ $tasks->links() }}
        </nav>
    @endif
{{-- </div> --}}
@endsection

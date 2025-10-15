@extends('admin.layouts.app')
@section('title', 'Edit Slider')
@section('content')
<div class="content-wrapper">

    <!-- Header -->
    <div class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1 class="m-0">Edit Slider</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Home</a></li>
                        <li class="breadcrumb-item"><a href="{{ route('admin.sliders.index') }}">Sliders</a></li>
                        <li class="breadcrumb-item active">Edit</li>
                    </ol>
                </div>
            </div>
        </div>
    </div>

    <!-- Content -->
    <section class="content">
        <div class="container-fluid">
            <div class="card">

                <div class="card-header">
                    <h3 class="card-title">Update Slider Details</h3>
                    <a href="{{ route('admin.sliders.index') }}" class="btn btn-sm btn-secondary float-right">Back</a>
                </div>

                <div class="card-body">
                    <form action="{{ route('admin.sliders.update', $slider->id) }}" method="POST" enctype="multipart/form-data">
                        @csrf
                        @method('PUT')

                        <!-- Title -->
                        <div class="form-group">
                            <label for="title">Title <span class="text-danger">*</span></label>
                            <input type="text" name="title" id="title"
                                value="{{ old('title', $slider->title) }}"
                                class="form-control @error('title') is-invalid @enderror">
                            @error('title')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Sub Title -->
                        <div class="form-group">
                            <label for="sub_title">Sub Title <span class="text-danger">*</span></label>
                            <input type="text" name="sub_title" id="sub_title"
                                value="{{ old('sub_title', $slider->sub_title) }}"
                                class="form-control @error('sub_title') is-invalid @enderror">
                            @error('sub_title')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Current Image Preview -->
                        @if($slider->slider_image)
                            <div class="form-group">
                                <label>Current Image:</label><br>
                                <img src="{{ asset('storage/'.$slider->slider_image) }}" 
                                     alt="Slider Image" 
                                     width="120" height="80"
                                     style="object-fit: cover; border-radius:5px;">
                            </div>
                        @endif

                        <!-- Upload New Image -->
                        <div class="form-group">
                            <label for="slider_image">Change Image</label>
                            <input type="file" name="slider_image" id="slider_image"
                                class="form-control-file @error('slider_image') is-invalid @enderror">
                            @error('slider_image')
                                <div class="invalid-feedback d-block">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Status -->
                        <div class="form-group">
                            <label for="status">Status <span class="text-danger">*</span></label>
                            <select name="status" id="status"
                                class="form-control @error('status') is-invalid @enderror">
                                <option value="1" {{ old('status', $slider->status) == '1' ? 'selected' : '' }}>Active</option>
                                <option value="0" {{ old('status', $slider->status) == '0' ? 'selected' : '' }}>Inactive</option>
                            </select>
                            @error('status')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Buttons -->
                        <div class="form-group mt-3">
                            <button type="submit" class="btn btn-primary">Update Slider</button>
                            <a href="{{ route('admin.sliders.index') }}" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </section>
</div>
@endsection

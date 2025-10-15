@extends('admin.layouts.app')
@section('title', 'Coupon Update')
@section('content')
<div class="content-wrapper">

    <!-- Header -->
    <div class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1 class="m-0">Update New Coupon</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Home</a></li>
                        <li class="breadcrumb-item"><a href="{{ route('admin.coupons.index') }}">Coupons</a></li>
                        <li class="breadcrumb-item active">Create</li>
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
                    <h3 class="card-title">Update Coupon Details</h3>
                    <a href="{{ route('admin.coupons.index') }}" class="btn btn-sm btn-secondary float-right">Back</a>
                </div>

                <div class="card-body">
                    <form action="{{ route('admin.coupons.update', $coupon->id) }}" method="POST">
                        @csrf
                        @method('PUT')

                        <!-- Title -->
                        <div class="form-group">
                            <label for="title">Title <span class="text-danger">*</span></label>
                            <input type="text" name="title" id="title"
                                value="{{ old('title', $coupon->title) }}"
                                class="form-control @error('title') is-invalid @enderror">
                            @error('title')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Coupon Code -->
                        <div class="form-group">
                            <label for="coupon_code">Coupon Code <span class="text-danger">*</span></label>
                            <input type="text" name="coupon_code" id="coupon_code"
                                value="{{ old('coupon_code', $coupon->coupon_code) }}"
                                class="form-control @error('coupon_code') is-invalid @enderror">
                            @error('coupon_code')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Valid From -->
                        <div class="form-group">
                            <label for="valid_from">Valid From <span class="text-danger">*</span></label>
                            <input type="date" name="valid_from" id="valid_from"
                                value="{{ old('valid_from', $coupon->valid_from) }}"
                                class="form-control @error('valid_from') is-invalid @enderror">
                            @error('valid_from')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Valid To -->
                        <div class="form-group">
                            <label for="valid_to">Valid To <span class="text-danger">*</span></label>
                            <input type="date" name="valid_to" id="valid_to"
                                value="{{ old('valid_to', $coupon->valid_to) }}"
                                class="form-control @error('valid_to') is-invalid @enderror">
                            @error('valid_to')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Discount Amount -->
                        <div class="form-group">
                            <label for="discount_amount">Discount Amount (₹) <span class="text-danger">*</span></label>
                            <input type="number" step="0.01" name="discount_amount" id="discount_amount"
                                value="{{ old('discount_amount', $coupon->discount_amount) }}"
                                class="form-control @error('discount_amount') is-invalid @enderror">
                            @error('discount_amount')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Status -->
                        <div class="form-group">
                            <label for="status">Status <span class="text-danger">*</span></label>
                            <select name="status" id="status"
                                class="form-control @error('status') is-invalid @enderror">
                                <option value="1" {{ old('status', $coupon->status) == 1 ? 'selected' : '' }}>Active</option>
                                <option value="0" {{ old('status', $coupon->status) == 0 ? 'selected' : '' }}>Inactive</option>
                            </select>
                            @error('status')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Submit Buttons -->
                        <div class="form-group mt-3">
                            <button type="submit" class="btn btn-success">Update Coupon</button>
                            <a href="{{ route('admin.coupons.index') }}" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>



            </div>
        </div>
    </section>
</div>
@endsection

@extends('layouts.admin')

@section('page_title', 'Edit Household')
@section('page_icon')
    <i class="fas fa-edit"></i>
@endsection

@section('content')
<div class="row">
    <div class="col-lg-8 mx-auto">
        <div class="card" style="background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); border: none;">
            <div class="card-body" style="padding: 30px;">

                <form action="{{ route('admin.households.update', $household) }}" method="POST">
                    @csrf
                    @method('PUT')

                    <!-- Household Name -->
                    <div class="mb-3">
                        <label for="household_name" class="form-label">
                            <i class="fas fa-home"></i> Household Name
                        </label>
                        <input type="text" class="form-control @error('household_name') is-invalid @enderror"
                               id="household_name" name="household_name"
                               value="{{ old('household_name', $household->household_name) }}">
                        @error('household_name')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <!-- Location Section -->
                    <h6 style="margin-bottom: 20px; font-weight: 600; color: #333;">
                        <i class="fas fa-map"></i> Location Information
                    </h6>
                    <input type="hidden" name="barangay_id" value="{{ $barangayId }}">

                    <div class="mb-3">
                        <label for="sitio_id" class="form-label">Sitio</label>
                        <select class="form-select @error('sitio_id') is-invalid @enderror" id="sitio_id" name="sitio_id">
                            <option value="">-- Select Sitio --</option>
                            @foreach($sitios as $sitio)
                                <option value="{{ $sitio->sitio_id }}"
                                    @selected(old('sitio_id', $household->address?->sitio_id) == $sitio->sitio_id)>
                                    {{ $sitio->sitio_name }}
                                </option>
                            @endforeach
                        </select>
                        @error('sitio_id')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="purok_id" class="form-label">Purok</label>
                        <select class="form-select @error('purok_id') is-invalid @enderror" id="purok_id" name="purok_id">
                            <option value="">-- Select Purok --</option>
                            @foreach($puroks as $purok)
                                <option value="{{ $purok->purok_id }}" data-sitio-id="{{ $purok->sitio_id }}"
                                    @selected(old('purok_id', $household->address?->purok_id) == $purok->purok_id)>
                                    {{ $purok->purok_name }}
                                </option>
                            @endforeach
                        </select>
                        @error('purok_id')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <!-- Street Address -->
                    <div class="mb-3">
                        <label for="street_address" class="form-label">Street Address</label>
                        <input type="text" class="form-control @error('street_address') is-invalid @enderror"
                               id="street_address" name="street_address"
                               value="{{ old('street_address', $household->address?->street) }}">
                        @error('street_address')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <!-- Contact Information -->
                    <h6 style="margin-bottom: 20px; font-weight: 600; color: #333;">
                        <i class="fas fa-phone"></i> Contact Information
                    </h6>

                    <div class="mb-3">
                        <label for="contact_number" class="form-label">Contact Number</label>
                        <input type="tel" class="form-control @error('contact_number') is-invalid @enderror"
                               id="contact_number" name="contact_number"
                               value="{{ old('contact_number', $household->contact_number) }}">
                        @error('contact_number')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" class="form-control @error('email') is-invalid @enderror"
                               id="email" name="email"
                               value="{{ old('email', $household->email) }}">
                        @error('email')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="emergency_contact" class="form-label">Emergency Contact</label>
                        <input type="text" class="form-control @error('emergency_contact') is-invalid @enderror"
                               id="emergency_contact" name="emergency_contact"
                               value="{{ old('emergency_contact', $household->emergency_contact) }}">
                        @error('emergency_contact')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <!-- Form Actions -->
                    <div style="display: flex; gap: 10px; justify-content: flex-end;">
                        <a href="{{ route('admin.households.show', $household) }}" class="btn btn-secondary">
                            <i class="fas fa-times"></i> Cancel
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> Save Changes
                        </button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

@push('scripts')
<script>
    var sitioSelect = document.getElementById('sitio_id');
    var purokSelect = document.getElementById('purok_id');
    var purokOptions = Array.from(purokSelect.querySelectorAll('option[data-sitio-id]'));
    var selectedPurokId = purokSelect.value;

    function filterPuroks() {
        var sitioId = sitioSelect.value;
        purokSelect.innerHTML = '<option value="">-- Select Purok --</option>';
        purokOptions.forEach(function(option) {
            if (option.dataset.sitioId === sitioId) {
                purokSelect.appendChild(option.cloneNode(true));
            }
        });
        if (Array.from(purokSelect.options).some(function(option) { return option.value === selectedPurokId; })) {
            purokSelect.value = selectedPurokId;
        } else {
            selectedPurokId = '';
        }
    }

    sitioSelect.addEventListener('change', function() {
        selectedPurokId = '';
        filterPuroks();
    });

    filterPuroks();
</script>
@endpush

@endsection

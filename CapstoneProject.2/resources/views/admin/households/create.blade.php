@extends('layouts.admin')

@section('page_title', 'New Household')
@section('page_icon')
    <i class="fas fa-plus-circle"></i>
@endsection

@section('content')
<div class="row">
    <div class="col-lg-8 mx-auto">
        <div class="card" style="background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); border: none;">
            <div class="card-body" style="padding: 30px;">

                <form action="{{ route('admin.households.store') }}" method="POST">
                    @csrf

                    <p class="text-muted mb-3">
                        Fields marked <span class="required-marker" aria-hidden="true">*</span> are required.
                    </p>

                    <!-- Household Name -->
                    <div class="mb-3">
                        <label for="household_name" class="form-label">
                            <i class="fas fa-home"></i> Household Name <span class="required-marker" aria-hidden="true">*</span>
                        </label>
                        <input type="text" class="form-control @error('household_name') is-invalid @enderror"
                               id="household_name" name="household_name"
                               placeholder="e.g., Santos Family" value="{{ old('household_name') }}" required>
                        @error('household_name')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <!-- Contact Information -->
                    <h6 style="margin-bottom: 20px; font-weight: 600; color: #333;">
                        <i class="fas fa-phone"></i> Contact Information
                    </h6>

                    <div class="mb-3">
                        <label for="contact_number" class="form-label">Contact Number <span class="required-marker" aria-hidden="true">*</span></label>
                        <input type="tel" class="form-control @error('contact_number') is-invalid @enderror"
                               id="contact_number" name="contact_number" placeholder="09XX-XXX-XXXX"
                               value="{{ old('contact_number') }}" required>
                        @error('contact_number')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address <span class="required-marker" aria-hidden="true">*</span></label>
                        <input type="email" class="form-control @error('email') is-invalid @enderror"
                               id="email" name="email" placeholder="example@email.com"
                               value="{{ old('email') }}" required>
                        @error('email')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="emergency_contact" class="form-label">Emergency Contact <span class="required-marker" aria-hidden="true">*</span></label>
                        <input type="text" class="form-control @error('emergency_contact') is-invalid @enderror"
                               id="emergency_contact" name="emergency_contact"
                               placeholder="Emergency contact information" value="{{ old('emergency_contact') }}" required>
                        @error('emergency_contact')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <!-- Location Section -->
                    <h6 style="margin-bottom: 20px; font-weight: 600; color: #333;">
                        <i class="fas fa-map"></i> Location Information — Barangay Mambaling
                    </h6>
                    <input type="hidden" name="barangay_id" value="{{ $barangayId }}">

                    <div class="mb-3">
                        <label for="sitio_id" class="form-label"><i class="fas fa-location-dot"></i> Sitio <span class="required-marker" aria-hidden="true">*</span></label>
                        <select class="form-select @error('sitio_id') is-invalid @enderror" id="sitio_id" name="sitio_id" required>
                            <option value="">-- Select Sitio --</option>
                            @foreach($sitios as $sitio)
                                <option value="{{ $sitio->sitio_id }}" @selected(old('sitio_id') == $sitio->sitio_id)>
                                    {{ $sitio->sitio_name }}
                                </option>
                            @endforeach
                        </select>
                        @error('sitio_id')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="purok_id" class="form-label">Purok <span class="required-marker" aria-hidden="true">*</span></label>
                        <select class="form-select @error('purok_id') is-invalid @enderror" id="purok_id" name="purok_id" required>
                            <option value="">-- Select Purok --</option>
                            @foreach($puroks as $purok)
                                <option value="{{ $purok->purok_id }}" data-sitio-id="{{ $purok->sitio_id }}"
                                    @selected(old('purok_id') == $purok->purok_id)>
                                    {{ $purok->purok_name }}
                                </option>
                            @endforeach
                        </select>
                        @error('purok_id')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="mb-3">
                        <label for="street_address" class="form-label">
                            <i class="fas fa-road"></i> Street Address
                        </label>
                        <input type="text" class="form-control @error('street_address') is-invalid @enderror"
                               id="street_address" name="street_address"
                               placeholder="e.g., Main Street, Building 5" value="{{ old('street_address') }}">
                        @error('street_address')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>

                    <hr>

                    <h6 style="margin-bottom: 8px; font-weight: 600; color: #333;">
                        <i class="fas fa-users"></i> Household Members <span class="required-marker" aria-hidden="true">*</span>
                    </h6>
                    <p class="text-muted mb-3">Add every known household member before saving. You can add as many members as needed.</p>
                    @php
                        $formMembers = old('members', [[]]);
                        if (!is_array($formMembers) || count($formMembers) === 0) {
                            $formMembers = [[]];
                        }
                    @endphp
                    <div id="household-members">
                        @foreach($formMembers as $index => $member)
                            @include('admin.households._member-fields', ['index' => $index, 'member' => $member])
                        @endforeach
                    </div>
                    @error('members')
                        <div class="text-danger mb-3">{{ $message }}</div>
                    @enderror
                    <button type="button" class="btn btn-outline-primary btn-sm mb-3" id="add-household-member">
                        <i class="fas fa-plus"></i> Add Member
                    </button>

                    <template id="household-member-template">
                        @include('admin.households._member-fields', ['index' => '__INDEX__', 'member' => []])
                    </template>

                    <hr>

                    <!-- Form Actions -->
                    <div style="display: flex; gap: 10px; justify-content: flex-end;">
                        <a href="{{ route('admin.households.index') }}" class="btn btn-secondary">
                            <i class="fas fa-times"></i> Cancel
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> Create Household
                        </button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

@push('scripts')
<script>
    var membersContainer = document.getElementById('household-members');
    var memberTemplate = document.getElementById('household-member-template');
    var nextMemberIndex = membersContainer.querySelectorAll('.household-member').length;

    document.getElementById('add-household-member').addEventListener('click', function() {
        var html = memberTemplate.innerHTML.split('__INDEX__').join(nextMemberIndex++);
        membersContainer.insertAdjacentHTML('beforeend', html);
        updateMemberRemoveButtons();
    });

    membersContainer.addEventListener('click', function(event) {
        if (event.target.closest('.remove-household-member')) {
            event.target.closest('.household-member').remove();
            updateMemberRemoveButtons();
        }
    });

    function updateMemberRemoveButtons() {
        var rows = membersContainer.querySelectorAll('.household-member');
        rows.forEach(function(row) {
            row.querySelector('.remove-household-member').disabled = rows.length === 1;
        });
    }

    updateMemberRemoveButtons();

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

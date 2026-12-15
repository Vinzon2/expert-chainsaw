<div class="household-member border rounded p-3 mb-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <strong>Member</strong>
        <button type="button" class="btn btn-outline-danger btn-sm remove-household-member">
            <i class="fas fa-times"></i> Remove
        </button>
    </div>
    <div class="row">
        <div class="col-md-4 mb-3">
            <label class="form-label">First Name <span class="required-marker" aria-hidden="true">*</span></label>
            <input type="text" class="form-control" name="members[{{ $index }}][first_name]"
                   value="{{ $member['first_name'] ?? '' }}" required>
            @if($errors->has("members.$index.first_name"))
                <div class="text-danger small">{{ $errors->first("members.$index.first_name") }}</div>
            @endif
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Middle Name</label>
            <input type="text" class="form-control" name="members[{{ $index }}][middle_name]"
                   value="{{ $member['middle_name'] ?? '' }}">
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Last Name <span class="required-marker" aria-hidden="true">*</span></label>
            <input type="text" class="form-control" name="members[{{ $index }}][last_name]"
                   value="{{ $member['last_name'] ?? '' }}" required>
            @if($errors->has("members.$index.last_name"))
                <div class="text-danger small">{{ $errors->first("members.$index.last_name") }}</div>
            @endif
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Birth Date <span class="required-marker" aria-hidden="true">*</span></label>
            <input type="date" class="form-control" name="members[{{ $index }}][birth_date]"
                   value="{{ $member['birth_date'] ?? '' }}" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Sex <span class="required-marker" aria-hidden="true">*</span></label>
            <select class="form-select" name="members[{{ $index }}][sex]" required>
                <option value="">-- Select Sex --</option>
                <option value="M" @selected(($member['sex'] ?? '') === 'M')>Male</option>
                <option value="F" @selected(($member['sex'] ?? '') === 'F')>Female</option>
            </select>
            @if($errors->has("members.$index.sex"))
                <div class="text-danger small">{{ $errors->first("members.$index.sex") }}</div>
            @endif
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Household Relationship</label>
            <select class="form-select" name="members[{{ $index }}][relation]">
                <option value="">-- Select Relationship --</option>
                @foreach(['Head', 'Spouse', 'Child', 'Parent', 'Sibling', 'Grandchild', 'Others'] as $relation)
                    <option value="{{ $relation }}" @selected(($member['relation'] ?? '') === $relation)>{{ $relation }}</option>
                @endforeach
            </select>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Civil Status</label>
            <select class="form-select" name="members[{{ $index }}][civil_status]">
                <option value="">-- Select Status --</option>
                @foreach(['Single', 'Married', 'Widowed', 'Separated'] as $status)
                    <option value="{{ $status }}" @selected(($member['civil_status'] ?? '') === $status)>{{ $status }}</option>
                @endforeach
            </select>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Religion</label>
            <input type="text" class="form-control" name="members[{{ $index }}][religion]"
                   value="{{ $member['religion'] ?? '' }}">
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Education</label>
            <select class="form-select" name="members[{{ $index }}][education_level]">
                <option value="">-- Select Education --</option>
                @foreach(['Elementary', 'High School', 'College', 'Post Graduate'] as $education)
                    <option value="{{ $education }}" @selected(($member['education_level'] ?? '') === $education)>{{ $education }}</option>
                @endforeach
            </select>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Occupation</label>
            <input type="text" class="form-control" name="members[{{ $index }}][occupation]"
                   value="{{ $member['occupation'] ?? '' }}">
        </div>
        <div class="col-md-12 mb-3">
            <fieldset>
                <legend class="form-label fs-6 mb-2">Categories</legend>
                <div class="d-flex align-items-center gap-3">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" value="1"
                               name="members[{{ $index }}][is_pwd]" @checked(!empty($member['is_pwd']))>
                        <label class="form-check-label">PWD</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" value="1"
                               name="members[{{ $index }}][is_pregnant]" @checked(!empty($member['is_pregnant']))>
                        <label class="form-check-label">Pregnant</label>
                    </div>
                </div>
                <small class="form-text text-muted">Select any applicable categories.</small>
            </fieldset>
        </div>
    </div>
</div>

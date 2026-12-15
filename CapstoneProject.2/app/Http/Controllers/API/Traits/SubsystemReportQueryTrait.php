<?php

namespace App\Http\Controllers\API\Traits;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

trait SubsystemReportQueryTrait
{
    private function queryEvacuationRecords(Request $request)
    {
        $query = DB::table('evacuation_records');

        if (Schema::hasTable('disaster_events')) {
            $query->leftJoin('disaster_events', 'evacuation_records.event_id', '=', 'disaster_events.event_id')
                  ->addSelect('disaster_events.name as event_name');
        } else {
            $query->selectRaw('NULL as event_name');
        }

        if (Schema::hasTable('evacuation_centers')) {
            $query->leftJoin('evacuation_centers', 'evacuation_records.center_id', '=', 'evacuation_centers.evacuation_center_id')
                  ->addSelect('evacuation_centers.name as center_name');
        } else {
            $query->selectRaw('NULL as center_name');
        }

        if (Schema::hasTable('households')) {
            $query->leftJoin('households', 'evacuation_records.household_id', '=', 'households.household_id')
                  ->addSelect('households.household_name', 'households.household_id');

            if (Schema::hasTable('addresses')) {
                $query->leftJoin('addresses', 'households.address_id', '=', 'addresses.address_id');
                if (Schema::hasTable('sitios')) {
                    $query->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
                          ->addSelect('sitios.sitio_name as purok_sitio');
                } else {
                    $query->selectRaw('NULL as purok_sitio');
                }

                if (Schema::hasTable('barangays')) {
                    $query->leftJoin('barangays', 'addresses.barangay_id', '=', 'barangays.barangay_id');
                    $col = Schema::hasColumn('barangays', 'barangay_name') ? 'barangay_name' : (Schema::hasColumn('barangays', 'name') ? 'name' : null);
                    $col ? $query->addSelect("barangays.{$col} as barangay_name") : $query->selectRaw('NULL as barangay_name');
                } else {
                    $query->selectRaw('NULL as barangay_name');
                }
            } else {
                $query->selectRaw('NULL as purok_sitio, NULL as barangay_name');
            }
        } else {
            $query->selectRaw('NULL as household_name, NULL as household_id, NULL as purok_sitio, NULL as barangay_name');
        }

        $query->addSelect('evacuation_records.*');
        if ($request->filled('date_from')) $query->whereDate('evacuation_records.created_at', '>=', $request->date_from);
        if ($request->filled('date_to')) $query->whereDate('evacuation_records.created_at', '<=', $request->date_to);
        if ($request->filled('status')) $query->where('evacuation_records.status', $request->status);

        return $query->orderByDesc('evacuation_records.created_at');
    }

    private function queryRescueRecords(Request $request)
    {
        $query = DB::table('responder_assignments');

        if (Schema::hasTable('responders')) {
            $query->leftJoin('responders', 'responder_assignments.responder_id', '=', 'responders.responder_id')
                  ->addSelect('responders.full_name as responder_name');
        } else {
            $query->selectRaw('NULL as responder_name');
        }

        if (Schema::hasTable('rescue_teams')) {
            $query->leftJoin('rescue_teams', 'responder_assignments.team_id', '=', 'rescue_teams.team_id')
                  ->addSelect('rescue_teams.team_name', 'rescue_teams.team_type');
        } else {
            $query->selectRaw('NULL as team_name, NULL as team_type');
        }

        $query->addSelect('responder_assignments.*');
        if ($request->filled('status')) $query->where('responder_assignments.status', $request->status);
        if ($request->filled('incident_type') && Schema::hasTable('rescue_teams')) {
            $query->where('rescue_teams.team_type', $request->incident_type);
        }
        if ($request->filled('date_from')) $query->whereDate('responder_assignments.assigned_at', '>=', $request->date_from);
        if ($request->filled('date_to')) $query->whereDate('responder_assignments.assigned_at', '<=', $request->date_to);

        return $query->orderByDesc('responder_assignments.assigned_at');
    }

    private function queryLogisticsRecords(Request $request)
    {
        $query = DB::table('resource_requests');

        if (Schema::hasTable('evacuation_centers')) {
            $query->leftJoin('evacuation_centers', 'resource_requests.evacuation_center_id', '=', 'evacuation_centers.evacuation_center_id')
                  ->addSelect('evacuation_centers.name as center_name');
        } else {
            $query->selectRaw('NULL as center_name');
        }

        $query->selectRaw('NULL as urgency_label');

        if (Schema::hasTable('resource_request_types')) {
            $query->leftJoin('resource_request_types', 'resource_requests.resource_type_id', '=', 'resource_request_types.type_id')
                  ->addSelect(
                      DB::raw('COALESCE(resource_request_types.type_label, resource_requests.item_name) as resource_type'),
                      'resource_request_types.category as category'
                  );
        } else {
            $query->selectRaw('resource_requests.item_name as resource_type, NULL as category');
        }

        if (Schema::hasTable('resource_request_status')) {
            $query->leftJoin('resource_request_status', 'resource_requests.status_id', '=', 'resource_request_status.status_id')
                  ->addSelect('resource_request_status.status_label', 'resource_request_status.status_key');
        } else {
            $query->selectRaw('NULL as status_label, NULL as status_key');
        }

        $query->addSelect('resource_requests.*');
        if ($request->filled('status') && Schema::hasTable('resource_request_status')) {
            $query->where('resource_request_status.status_key', $request->status);
        }
        if ($request->filled('item_type')) {
            $itemType = '%' . $request->item_type . '%';
            $query->where(function ($q) use ($itemType) {
                $q->where('resource_requests.item_name', 'like', $itemType);
                if (Schema::hasTable('resource_request_types')) {
                    $q->orWhere('resource_request_types.type_label', 'like', $itemType);
                }
            });
        }
        if ($request->filled('date_from')) $query->whereDate('resource_requests.created_at', '>=', $request->date_from);
        if ($request->filled('date_to')) $query->whereDate('resource_requests.created_at', '<=', $request->date_to);

        return $query->orderByDesc('resource_requests.created_at');
    }
}

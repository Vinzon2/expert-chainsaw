<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SafeTrack Account Credentials</title>
</head>
<body style="margin: 0; padding: 0; background-color: #f1f5f9; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; color: #1e293b;">
    <table border="0" cellpadding="0" cellspacing="0" width="100%" style="background-color: #f1f5f9; padding: 30px 15px;">
        <tr>
            <td align="center">
                <!-- Main Container -->
                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="max-width: 600px; background-color: #ffffff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -2px rgba(0, 0, 0, 0.1);">
                    
                    <!-- Header -->
                    <tr>
                        <td style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); padding: 32px 30px; text-align: center;">
                            <h1 style="margin: 0 0 6px 0; font-size: 26px; font-weight: 800; color: #ffffff; letter-spacing: -0.5px;">
                                Safe<span style="color: #38bdf8;">Track</span>
                            </h1>
                            <p style="margin: 0; font-size: 13px; color: #94a3b8; text-transform: uppercase; letter-spacing: 1px; font-weight: 600;">
                                Barangay Mambaling DRRM & Evacuation Management
                            </p>
                        </td>
                    </tr>

                    <!-- Body Content -->
                    <tr>
                        <td style="padding: 35px 30px;">
                            <h2 style="margin: 0 0 16px 0; font-size: 20px; font-weight: 700; color: #0f172a;">
                                Welcome, {{ $user->name }}!
                            </h2>
                            <p style="margin: 0 0 20px 0; font-size: 15px; line-height: 1.6; color: #475569;">
                                A household account has been created for your family (<strong>{{ $household->household_name }}</strong>) in the SafeTrack system. Below are your temporary login credentials:
                            </p>

                            <!-- Credentials Box -->
                            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="background-color: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; margin-bottom: 24px;">
                                <tr>
                                    <td style="padding: 20px 24px;">
                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                            <tr>
                                                <td style="padding-bottom: 12px; font-size: 13px; color: #64748b; font-weight: 600; width: 40%;">Household Name:</td>
                                                <td style="padding-bottom: 12px; font-size: 15px; color: #0f172a; font-weight: 700;">{{ $household->household_name }}</td>
                                            </tr>
                                            <tr>
                                                <td style="padding-bottom: 12px; font-size: 13px; color: #64748b; font-weight: 600;">Household ID:</td>
                                                <td style="padding-bottom: 12px; font-size: 15px; color: #0f172a; font-weight: 700;">{{ $household->household_id }}</td>
                                            </tr>
                                            <tr>
                                                <td style="padding-bottom: 12px; font-size: 13px; color: #64748b; font-weight: 600;">Head Username:</td>
                                                <td style="padding-bottom: 12px; font-size: 15px; color: #0284c7; font-weight: 700; font-family: monospace;">{{ $user->username }}</td>
                                            </tr>
                                            <tr>
                                                <td style="padding-bottom: 12px; font-size: 13px; color: #64748b; font-weight: 600;">Registered Email:</td>
                                                <td style="padding-bottom: 12px; font-size: 14px; color: #334155;">{{ $user->email }}</td>
                                            </tr>
                                            <tr>
                                                <td style="padding-top: 4px; font-size: 13px; color: #64748b; font-weight: 600; vertical-align: middle;">Unified Password:</td>
                                                <td style="padding-top: 4px;">
                                                    <span style="display: inline-block; background-color: #e0f2fe; color: #0369a1; padding: 6px 14px; font-size: 17px; font-family: 'Courier New', Courier, monospace; font-weight: 800; border-radius: 6px; letter-spacing: 1px; border: 1px dashed #7dd3fc;">
                                                        {{ $tempPassword }}
                                                    </span>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>

                            @if(!empty($members) && count($members) > 0)
                            <!-- Member Profiles Roster -->
                            <div style="margin-top: 10px; margin-bottom: 24px;">
                                <h3 style="margin: 0 0 8px 0; font-size: 15px; font-weight: 700; color: #0f172a;">
                                    Family Member Profiles (Mobile Profile Selection)
                                </h3>
                                <p style="margin: 0 0 14px 0; font-size: 13px; color: #64748b; line-height: 1.5;">
                                    Your family shares one unified household account. When family members open the SafeTrack mobile app on their phones, they select their individual profile below for personalized reporting and location tracking:
                                </p>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="border: 1px solid #e2e8f0; border-radius: 8px; overflow: hidden; background-color: #ffffff;">
                                    <tr style="background-color: #f1f5f9; text-align: left;">
                                        <th style="padding: 10px 14px; font-size: 12px; font-weight: 700; color: #475569; width: 8%;">#</th>
                                        <th style="padding: 10px 14px; font-size: 12px; font-weight: 700; color: #475569; width: 34%;">Member ID</th>
                                        <th style="padding: 10px 14px; font-size: 12px; font-weight: 700; color: #475569; width: 38%;">Name</th>
                                        <th style="padding: 10px 14px; font-size: 12px; font-weight: 700; color: #475569; width: 20%;">Relation</th>
                                    </tr>
                                    @foreach($members as $idx => $m)
                                    <tr style="border-top: 1px solid #f1f5f9; background-color: {{ $idx % 2 === 0 ? '#ffffff' : '#fafafa' }};">
                                        <td style="padding: 10px 14px; font-size: 13px; color: #94a3b8; font-weight: 600;">{{ $idx + 1 }}</td>
                                        <td style="padding: 10px 14px; font-size: 14px; font-family: monospace; font-weight: 700; color: #0284c7;">
                                            {{ is_object($m) ? $m->member_id : ($m['member_id'] ?? 'HM-...') }}
                                        </td>
                                        <td style="padding: 10px 14px; font-size: 13px; font-weight: 600; color: #1e293b;">
                                            {{ is_object($m) ? ($m->name ?? ($m->first_name . ' ' . $m->last_name)) : ($m['name'] ?? (($m['first_name'] ?? '') . ' ' . ($m['last_name'] ?? ''))) }}
                                        </td>
                                        <td style="padding: 10px 14px; font-size: 12px; color: #64748b;">
                                            {{ is_object($m) ? ($m->relation ?? 'Member') : ($m['relation'] ?? 'Member') }}
                                        </td>
                                    </tr>
                                    @endforeach
                                </table>
                            </div>
                            @endif

                            <!-- Action Button -->
                            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="margin-bottom: 28px;">
                                <tr>
                                    <td align="center">
                                        <a href="{{ $loginUrl }}" target="_blank" style="display: inline-block; background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%); color: #ffffff; text-decoration: none; padding: 14px 32px; font-size: 15px; font-weight: 700; border-radius: 8px; box-shadow: 0 4px 6px -1px rgba(2, 132, 199, 0.3);">
                                            Log In to Your SafeTrack Account &rarr;
                                        </a>
                                    </td>
                                </tr>
                            </table>

                            <!-- Important Security Notice -->
                            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="background-color: #fffbeb; border-left: 4px solid #f59e0b; border-radius: 4px; margin-bottom: 20px;">
                                <tr>
                                    <td style="padding: 14px 16px;">
                                        <p style="margin: 0 0 6px 0; font-size: 13px; font-weight: 700; color: #b45309;">
                                            &#9888; Important Security Requirement:
                                        </p>
                                        <p style="margin: 0; font-size: 13px; line-height: 1.5; color: #92400e;">
                                            For the security of your household, you will be prompted to create your own permanent password as soon as you log in for the first time.
                                        </p>
                                    </td>
                                </tr>
                            </table>

                            <p style="margin: 0; font-size: 13px; line-height: 1.5; color: #64748b;">
                                If you did not register this household account or if you have questions, please reach out directly to the Barangay Mambaling Operations Center.
                            </p>
                        </td>
                    </tr>

                    <!-- Footer -->
                    <tr>
                        <td style="background-color: #f8fafc; border-top: 1px solid #e2e8f0; padding: 24px 30px; text-align: center;">
                            <p style="margin: 0 0 6px 0; font-size: 12px; color: #64748b; font-weight: 600;">
                                SafeTrack &bull; Disaster Risk Reduction & Management System
                            </p>
                            <p style="margin: 0; font-size: 11px; color: #94a3b8;">
                                Barangay Mambaling, Cebu City, Philippines 6000<br>
                                This is an automated notification. Please do not reply directly to this email.
                            </p>
                        </td>
                    </tr>

                </table>
            </td>
        </tr>
    </table>
</body>
</html>

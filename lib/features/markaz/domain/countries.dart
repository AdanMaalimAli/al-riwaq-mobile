/// Countries offered when creating a Markaz, with the time zone and currency
/// to start from. Names: `l10n.countryName(code)`.
class Country {
  const new(this.code, this.timezone, this.currency);

  /// ISO 3166-1 alpha-2.
  final String code;

  /// The most common one where there are several.
  final String timezone;

  /// ISO 4217.
  final String currency;
}

/// The first is the default. A country that isn't here is created without
/// one ("Another country"), in US dollars.
const countries = [
  Country('KE', 'Africa/Nairobi', 'KES'),
  Country('SO', 'Africa/Mogadishu', 'SOS'),
  Country('ET', 'Africa/Addis_Ababa', 'ETB'),
  Country('DJ', 'Africa/Djibouti', 'DJF'),
  Country('UG', 'Africa/Kampala', 'UGX'),
  Country('TZ', 'Africa/Dar_es_Salaam', 'TZS'),
  Country('RW', 'Africa/Kigali', 'RWF'),
  Country('SD', 'Africa/Khartoum', 'SDG'),
  Country('ZA', 'Africa/Johannesburg', 'ZAR'),
  Country('NG', 'Africa/Lagos', 'NGN'),
  Country('EG', 'Africa/Cairo', 'EGP'),
  Country('SA', 'Asia/Riyadh', 'SAR'),
  Country('AE', 'Asia/Dubai', 'AED'),
  Country('QA', 'Asia/Qatar', 'QAR'),
  Country('KW', 'Asia/Kuwait', 'KWD'),
  Country('BH', 'Asia/Bahrain', 'BHD'),
  Country('OM', 'Asia/Muscat', 'OMR'),
  Country('YE', 'Asia/Aden', 'YER'),
  Country('JO', 'Asia/Amman', 'JOD'),
  Country('TR', 'Europe/Istanbul', 'TRY'),
  Country('PK', 'Asia/Karachi', 'PKR'),
  Country('IN', 'Asia/Kolkata', 'INR'),
  Country('BD', 'Asia/Dhaka', 'BDT'),
  Country('MY', 'Asia/Kuala_Lumpur', 'MYR'),
  Country('ID', 'Asia/Jakarta', 'IDR'),
  Country('GB', 'Europe/London', 'GBP'),
  Country('SE', 'Europe/Stockholm', 'SEK'),
  Country('US', 'America/New_York', 'USD'),
  Country('CA', 'America/Toronto', 'CAD'),
  Country('AU', 'Australia/Sydney', 'AUD'),
];

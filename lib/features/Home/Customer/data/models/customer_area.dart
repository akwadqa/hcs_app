/// Areas offered when adding a customer. [apiValue] is sent as `location`
/// and shown as is (place names are not translated).
enum CustomerArea {
  doha('Ad Dawhah (Doha)'),
  abuNakhla('Abu Nakhla'),
  izghawa('Izghawa'),
  aspire('Aspire'),
  alThumama('Al Thumama'),
  alKhuraitiyat('Al Khuraitiyat'),
  alKhor('Al Khor'),
  alKhisa('Al Khisa'),
  duhail('Duhail'),
  alDafna('Al Dafna'),
  alRuwais('Al Ruwais'),
  alRayyan('Al Rayyan'),
  alZakhira('Al Zakhira'),
  alSadd('Al Sadd'),
  alSailiya('Al Sailiya'),
  alShahaniya('Al Shahaniya'),
  alSakhama('Al Sakhama'),
  alDaayen('Al Daayen'),
  alAziziya('Al Aziziya'),
  newAlGhanim('New Al Ghanim'),
  alGharrafa('Al Gharrafa'),
  thePearl('The Pearl'),
  alMarkhiya('Al Markhiya'),
  alMirqab('Al Mirqab'),
  alMeshaf('Al Meshaf'),
  oldAirport('Old Airport'),
  alMaamoura('Al Maamoura'),
  alMuntazah('Al Muntazah'),
  najma('Najma'),
  hilal('Hilal'),
  alWaab('Al Waab'),
  alWakrah('Al Wakrah'),
  alWukair('Al Wukair'),
  ummAlAmad('Umm Al Amad'),
  ummSalalAli('Umm Salal Ali'),
  ummSalalMohammed('Umm Salal Mohammed'),
  ummUbayriyah('Umm Ubayriyah'),
  ummQarn('Umm Qarn'),
  barwaCity('Barwa City'),
  barwaAlSailiya('Barwa Al Sailiya'),
  binOmran('Bin Omran'),
  binMahmoud('Bin Mahmoud'),
  binHajer('Bin Hajer'),
  southDuhail('South Duhail'),
  dukhan('Dukhan'),
  rawdatAlHamama('Rawdat Al Hamama'),
  rawdatRashed('Rawdat Rashed'),
  simaisma('Simaisma'),
  unaizah('Unaizah'),
  ainKhaled('Ain Khaled'),
  gharrafatAlRayyan('Gharrafat Al Rayyan'),
  labaib('Labaib'),
  lusail('Lusail'),
  madinatAlShamal('Madinat Al Shamal'),
  madinatKhalifaSouth('Madinat Khalifa South'),
  madinatKhalifaNorth('Madinat Khalifa North'),
  muither('Muither');

  const CustomerArea(this.apiValue);

  final String apiValue;

  static CustomerArea? fromApiValue(String? value) {
    for (final area in CustomerArea.values) {
      if (area.apiValue == value) return area;
    }
    return null;
  }
}

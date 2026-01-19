
class Prayer {
  int? code;
  String? status;
  Data? data;

  Prayer({this.code, this.status, this.data});

  Prayer.fromJson(Map<String, dynamic> json) {
    code = json["code"];
    status = json["status"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["code"] = code;
    _data["status"] = status;
    if(data != null) {
      _data["data"] = data?.toJson();
    }
    return _data;
  }
}

class Data {
  Timings? timings;

  Data({this.timings});

  Data.fromJson(Map<String, dynamic> json) {
    timings = json["timings"] == null ? null : Timings.fromJson(json["timings"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(timings != null) {
      _data["timings"] = timings?.toJson();
    }
    return _data;
  }
}


class Timings {
  String? fajr;
  String? sunrise;
  String? dhuhr;
  String? asr;
  String? sunset;
  String? maghrib;
  String? isha;
  String? imsak;
  String? midnight;
  String? firstthird;
  String? lastthird;

  Timings({this.fajr, this.sunrise, this.dhuhr, this.asr, this.sunset, this.maghrib, this.isha, this.imsak, this.midnight, this.firstthird, this.lastthird});

  Timings.fromJson(Map<String, dynamic> json) {
    fajr = json["Fajr"];
    sunrise = json["Sunrise"];
    dhuhr = json["Dhuhr"];
    asr = json["Asr"];
    sunset = json["Sunset"];
    maghrib = json["Maghrib"];
    isha = json["Isha"];
    imsak = json["Imsak"];
    midnight = json["Midnight"];
    firstthird = json["Firstthird"];
    lastthird = json["Lastthird"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["Fajr"] = fajr;
    _data["Sunrise"] = sunrise;
    _data["Dhuhr"] = dhuhr;
    _data["Asr"] = asr;
    _data["Sunset"] = sunset;
    _data["Maghrib"] = maghrib;
    _data["Isha"] = isha;
    _data["Imsak"] = imsak;
    _data["Midnight"] = midnight;
    _data["Firstthird"] = firstthird;
    _data["Lastthird"] = lastthird;
    return _data;
  }
}

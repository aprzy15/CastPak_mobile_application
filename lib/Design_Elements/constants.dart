import 'package:flutter/material.dart';

const kMaxBitrate = 5000;

const kBackgroundGradient = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xCCed8f03), Color(0xBFffb75e)],
  ),
);

const kSettingsTitleTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 20.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

const kSettingSubTitleTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 10.0,
  fontWeight: FontWeight.w400,
  color: Colors.black54,
);

const kSettingsIDTextStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 17.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

const kToggleButtonStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 17.0,
  fontWeight: FontWeight.w400,
  color: Colors.black87,
);

class CPDividerLine extends StatelessWidget {
  const CPDividerLine({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 20.0,
      thickness: 2.0,
      color: Colors.grey.withAlpha(70),
    );
  }
}

const kSplashAlpha = 25;

/// Mint Mobile isps list for Modem Auto Setup
const List<Map<String,String>> Mint_isps = [
  Mint_isp1,
  Mint_isp3,
  Mint_isp4,
  Mint_isp5,
  Mint_isp6,
  Mint_isp7,
  Mint_isp8,
  Mint_isp9,
  Mint_isp10,
  Mint_isp11,
  Mint_isp12
];

const Mint_isp1 = {
  '"-carrier"':'"T-Mobile GPRS"',
  '"-carrier_id"':'"1"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"fast.t-mobile.com"',
  '"-type"':'"default,supl,ia"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IP"',
  '"-mtu"':'"1440"'
};
const Mint_isp2 = {
  '"-carrier"':'"T-Mobile MMS"',
  '"-carrier_id"':'"1"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"TMUS"',
  '"-mmsc"':'"http://mms.msg.eng.t-mobile.com/mms/wapenc"',
  '"-type"':'"mms"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IP"',
  '"-mtu"':'"1440"',
  '"-bearer_bitmask"':'"1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17"'
};
const Mint_isp3 = {
  '"-carrier"':'"T-Mobile MMS"',
  '"-carrier_id"':'"1"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"TMUS"',
  '"-mmsc"':'"http://mms.msg.eng.t-mobile.com/mms/wapenc"',
  '"-type"':'"mms"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IPV6"',
  '"-bearer"':'"18"'
};
const Mint_isp4 = {
  '"-carrier"':'"T-Mobile IMS"',
  '"-carrier_id"':'"1"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"ims"',
  '"-type"':'"ims"',
  '"-modem_cognitive"':'"true"',
  '"-protocol"':'"IPV6"',
  '"-bearer_bitmask"':'"1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17"'
};
const Mint_isp5 = {
  '"-carrier"':'"T-Mobile IMS"',
  '"-carrier_id"':'"1"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"ims"',
  '"-type"':'"ims"',
  '"-modem_cognitive"':'"true"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IPV6"',
  '"-bearer"':'"18"'
};
const Mint_isp6 = {
  '"-carrier"':'"Project Fi - T"',
  '"-carrier_id"':'"1989"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"h2g2"',
  '"-user"':'"none"',
  '"-server"':'"*"',
  '"-password"':'"none"',
  '"-mmsc"':'"http://mmsc1.g-mms.com/mms/wapenc"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IP"',
  '"-mvno_match_data"':'"31026097"',
  '"-mvno_type"':'"IMSI"'
};
const Mint_isp7 = {
  '"-carrier"':'"MetroPCS 260"',
  '"-carrier_id"':'"1949"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"fast.metropcs.com"',
  '"-type"':'"ia"',
  '"-protocol"':'"IPV4V6"',
  '"-roaming_protocol"':'"IPV4V6"',
  '"-mvno_match_data"':'"6D38"',
  '"-mvno_type"':'"gid"'
};
const Mint_isp8 = {
  '"-carrier"':'"MetroPCS 260"',
  '"-carrier_id"':'"1949"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"fast.metropcs.com"',
  '"-mmsc"':'"http://metropcs.mmsmvno.com/mms/wapenc"',
  '"-type"':'"default,supl,mms"',
  '"-protocol"':'"IPV6"',
  '"-roaming_protocol"':'"IP"',
  '"-mvno_match_data"':'"6D38"',
  '"-mvno_type"':'"gid"'
};
const Mint_isp9 = {
  '"-carrier"':'"SIMPLE"',
  '"-carrier_id"':'"2078"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"simple"',
  '"-type"':'"default,mms,supl,hipri,fota"',
  '"-protocol"':'"IP"',
  '"-roaming_protocol"':'"IP"',
  '"-mmsc"':'"http://smpl.mms.msg.eng.t-mobile.com/mms/wapenc"',
  '"-mvno_type"':'"gid"',
  '"-mvno_match_data"':'"534D"'
};
const Mint_isp10 = {
  '"-carrier"':'"TFWAP"',
  '"-carrier_id"':'"2022"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"wap.tracfone"',
  '"-type"':'"default,mms,supl,hipri,fota"',
  '"-protocol"':'"IP"',
  '"-roaming_protocol"':'"IP"',
  '"-mmsc"':'"http://mms.tracfone.com"',
  '"-mvno_type"':'"gid"',
  '"-mvno_match_data"':'"deff"'
};
const Mint_isp11 = {
  '"-carrier"':'"TFWAP"',
  '"-carrier_id"':'"2022"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"wap.tracfone"',
  '"-type"':'"default,mms,supl,hipri,fota"',
  '"-protocol"':'"IP"',
  '"-roaming_protocol"':'"IP"',
  '"-mmsc"':'"http://mms.tracfone.com"',
  '"-mvno_type"':'"gid"',
  '"-mvno_match_data"':'"ddff"'
};
const Mint_isp12 = {
  '"-carrier"':'"Consumer Cellular"',
  '"-carrier_id"':'"2023"',
  '"-mcc"':'"310"',
  '"-mnc"':'"260"',
  '"-apn"':'"wholesale"',
  '"-mmsc"':'"http://wholesale.mmsmvno.com/mms/wapenc"',
  '"-mmsport"':'"80"',
  '"-type"':'"default,mms,supl,hipri"',
  '"-mvno_type"':'"gid"',
  '"-mvno_match_data"':'"2AC9"'
};

const List<String> rtmpStatus = [
  '"STREAM_OFF"',
  '"AUTH_OFF"'
];
const List<String> possibleValues = [
  '"generic"',
  '"wowza"',
  '"wowza_cloud"',
  '"ustream"',
  '"youtube"',
  '"dacast"',
  '"mediafusion"',
  '"restream"'
];
Map<String,dynamic> rtmpService = {
  '"value"':'"generic"',
  '"possible_values"': possibleValues.toString(),
};

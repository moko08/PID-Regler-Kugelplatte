<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.6.2">
<drawing>
<settings><setting alwaysvectorfont="no"/><setting verticaltext="up"/></settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers><layer number="1" name="Top" color="4" fill="1" visible="yes" active="yes"/><layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="yes"/><layer number="17" name="Pads" color="2" fill="1" visible="yes" active="yes"/><layer number="18" name="Vias" color="2" fill="1" visible="yes" active="yes"/><layer number="19" name="Unrouted" color="6" fill="1" visible="yes" active="yes"/><layer number="20" name="Dimension" color="24" fill="1" visible="yes" active="yes"/><layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="yes"/><layer number="22" name="bPlace" color="7" fill="1" visible="yes" active="yes"/><layer number="23" name="tOrigins" color="15" fill="1" visible="yes" active="yes"/><layer number="24" name="bOrigins" color="15" fill="1" visible="yes" active="yes"/><layer number="25" name="tNames" color="7" fill="1" visible="yes" active="yes"/><layer number="26" name="bNames" color="7" fill="1" visible="yes" active="yes"/><layer number="27" name="tValues" color="7" fill="1" visible="yes" active="yes"/><layer number="28" name="bValues" color="7" fill="1" visible="yes" active="yes"/><layer number="29" name="tStop" color="7" fill="1" visible="yes" active="yes"/><layer number="30" name="bStop" color="7" fill="1" visible="yes" active="yes"/><layer number="31" name="tCream" color="7" fill="1" visible="yes" active="yes"/><layer number="32" name="bCream" color="7" fill="1" visible="yes" active="yes"/><layer number="39" name="tKeepout" color="4" fill="1" visible="yes" active="yes"/><layer number="40" name="bKeepout" color="1" fill="1" visible="yes" active="yes"/><layer number="41" name="tRestrict" color="4" fill="1" visible="yes" active="yes"/><layer number="42" name="bRestrict" color="1" fill="1" visible="yes" active="yes"/><layer number="43" name="vRestrict" color="2" fill="1" visible="yes" active="yes"/><layer number="44" name="Drills" color="7" fill="1" visible="yes" active="yes"/><layer number="45" name="Holes" color="7" fill="1" visible="yes" active="yes"/><layer number="46" name="Milling" color="3" fill="1" visible="yes" active="yes"/><layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="yes"/><layer number="52" name="bDocu" color="7" fill="1" visible="yes" active="yes"/><layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/><layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/><layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/><layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/><layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/><layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/><layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/><layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/><layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/><layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/><layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/></layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="Kugelplatte">
<description>Bauteile fuer die ESP32-Unterrichtsdrohne</description>
<packages>
<package name="LED3">
<description>LED3</description>
<pad name="1" x="0" y="1.27" drill="0.8" diameter="1.7" shape="round"/>
<pad name="2" x="0" y="-1.27" drill="0.8" diameter="1.7" shape="round"/>
<wire x1="-1.9" y1="-1.9" x2="1.9" y2="-1.9" width="0.1" layer="51"/>
<wire x1="1.9" y1="-1.9" x2="1.9" y2="1.9" width="0.1" layer="51"/>
<wire x1="1.9" y1="1.9" x2="-1.9" y2="1.9" width="0.1" layer="51"/>
<wire x1="-1.9" y1="1.9" x2="-1.9" y2="-1.9" width="0.1" layer="51"/>
<text x="-1.9" y="2.3" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-1.9" y="-2.9" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="SOIC24W">
<description>SOIC24W</description>
<smd name="1" x="-6.985" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="13" x="6.985" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="2" x="-5.715" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="14" x="5.715" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="3" x="-4.445" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="15" x="4.445" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="4" x="-3.175" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="16" x="3.175" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="5" x="-1.905" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="17" x="1.905" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="6" x="-0.635" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="18" x="0.635" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="7" x="0.635" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="19" x="-0.635" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="8" x="1.905" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="20" x="-1.905" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="9" x="3.175" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="21" x="-3.175" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="10" x="4.445" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="22" x="-4.445" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="11" x="5.715" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="23" x="-5.715" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="12" x="6.985" y="-4.75" dx="0.6" dy="2.1" layer="1"/>
<smd name="24" x="-6.985" y="4.75" dx="0.6" dy="2.1" layer="1"/>
<wire x1="-7.7" y1="-3.75" x2="7.7" y2="-3.75" width="0.1" layer="51"/>
<wire x1="7.7" y1="-3.75" x2="7.7" y2="3.75" width="0.1" layer="51"/>
<wire x1="7.7" y1="3.75" x2="-7.7" y2="3.75" width="0.1" layer="51"/>
<wire x1="-7.7" y1="3.75" x2="-7.7" y2="-3.75" width="0.1" layer="51"/>
<circle x="-7.585" y="-4.75" radius="0.1" width="0.15" layer="21"/>
<text x="-7.7" y="4.15" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-7.7" y="-4.75" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="R0805">
<description>R0805</description>
<smd name="1" x="-1.05" y="0" dx="1.2" dy="1.4" layer="1"/>
<smd name="2" x="1.05" y="0" dx="1.2" dy="1.4" layer="1"/>
<wire x1="-1" y1="-0.63" x2="1" y2="-0.63" width="0.1" layer="51"/>
<wire x1="1" y1="-0.63" x2="1" y2="0.63" width="0.1" layer="51"/>
<wire x1="1" y1="0.63" x2="-1" y2="0.63" width="0.1" layer="51"/>
<wire x1="-1" y1="0.63" x2="-1" y2="-0.63" width="0.1" layer="51"/>
<text x="-1" y="1.03" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-1" y="-1.63" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="C0805">
<description>C0805</description>
<smd name="1" x="-1.05" y="0" dx="1.2" dy="1.4" layer="1"/>
<smd name="2" x="1.05" y="0" dx="1.2" dy="1.4" layer="1"/>
<wire x1="-1" y1="-0.63" x2="1" y2="-0.63" width="0.1" layer="51"/>
<wire x1="1" y1="-0.63" x2="1" y2="0.63" width="0.1" layer="51"/>
<wire x1="1" y1="0.63" x2="-1" y2="0.63" width="0.1" layer="51"/>
<wire x1="-1" y1="0.63" x2="-1" y2="-0.63" width="0.1" layer="51"/>
<text x="-1" y="1.03" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-1" y="-1.63" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="SOT23">
<description>SOT23</description>
<smd name="1" x="-1" y="0.95" dx="1.4" dy="0.7" layer="1"/>
<smd name="2" x="-1" y="-0.95" dx="1.4" dy="0.7" layer="1"/>
<smd name="3" x="1" y="0" dx="1.4" dy="0.7" layer="1"/>
<wire x1="-0.65" y1="-1.45" x2="0.65" y2="-1.45" width="0.1" layer="51"/>
<wire x1="0.65" y1="-1.45" x2="0.65" y2="1.45" width="0.1" layer="51"/>
<wire x1="0.65" y1="1.45" x2="-0.65" y2="1.45" width="0.1" layer="51"/>
<wire x1="-0.65" y1="1.45" x2="-0.65" y2="-1.45" width="0.1" layer="51"/>
<circle x="-2" y="0.95" radius="0.1" width="0.15" layer="21"/>
<text x="-0.65" y="1.85" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-0.65" y="-2.45" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="ELKO_D6">
<description>ELKO_D6</description>
<pad name="1" x="-1.25" y="0" drill="0.8" diameter="1.7" shape="round"/>
<pad name="2" x="1.25" y="0" drill="0.8" diameter="1.7" shape="round"/>
<wire x1="-3.15" y1="-3.15" x2="3.15" y2="-3.15" width="0.1" layer="51"/>
<wire x1="3.15" y1="-3.15" x2="3.15" y2="3.15" width="0.1" layer="51"/>
<wire x1="3.15" y1="3.15" x2="-3.15" y2="3.15" width="0.1" layer="51"/>
<wire x1="-3.15" y1="3.15" x2="-3.15" y2="-3.15" width="0.1" layer="51"/>
<text x="-3.15" y="3.55" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-3.15" y="-4.15" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="ELKO_D8">
<description>ELKO_D8</description>
<pad name="1" x="-1.75" y="0" drill="0.9" diameter="1.8" shape="round"/>
<pad name="2" x="1.75" y="0" drill="0.9" diameter="1.8" shape="round"/>
<wire x1="-4" y1="-4" x2="4" y2="-4" width="0.1" layer="51"/>
<wire x1="4" y1="-4" x2="4" y2="4" width="0.1" layer="51"/>
<wire x1="4" y1="4" x2="-4" y2="4" width="0.1" layer="51"/>
<wire x1="-4" y1="4" x2="-4" y2="-4" width="0.1" layer="51"/>
<text x="-4" y="4.4" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-4" y="-5" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="WANNE_2X5">
<description>WANNE_2X5</description>
<pad name="1" x="-5.08" y="-1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="2" x="-5.08" y="1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="3" x="-2.54" y="-1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="4" x="-2.54" y="1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="5" x="0" y="-1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="6" x="0" y="1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="7" x="2.54" y="-1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="8" x="2.54" y="1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="9" x="5.08" y="-1.27" drill="1" diameter="1.7" shape="round"/>
<pad name="10" x="5.08" y="1.27" drill="1" diameter="1.7" shape="round"/>
<wire x1="-10.15" y1="-4.45" x2="10.15" y2="-4.45" width="0.1" layer="51"/>
<wire x1="10.15" y1="-4.45" x2="10.15" y2="4.45" width="0.1" layer="51"/>
<wire x1="10.15" y1="4.45" x2="-10.15" y2="4.45" width="0.1" layer="51"/>
<wire x1="-10.15" y1="4.45" x2="-10.15" y2="-4.45" width="0.1" layer="51"/>
<text x="-10.15" y="4.85" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-10.15" y="-5.45" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="STIFTE_1X3">
<description>STIFTE_1X3</description>
<pad name="1" x="-2.54" y="0" drill="1" diameter="1.7" shape="round"/>
<pad name="2" x="0" y="0" drill="1" diameter="1.7" shape="round"/>
<pad name="3" x="2.54" y="0" drill="1" diameter="1.7" shape="round"/>
<wire x1="-3.81" y1="-1.27" x2="3.81" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.81" y1="-1.27" x2="3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.81" y1="1.27" x2="-3.81" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.81" y1="1.27" x2="-3.81" y2="-1.27" width="0.1" layer="51"/>
<text x="-3.81" y="1.67" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-3.81" y="-2.27" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="DEVKIT_S3">
<description>DEVKIT_S3</description>
<pad name="1" x="-26.67" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="2" x="-24.13" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="3" x="-21.59" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="4" x="-19.05" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="5" x="-16.51" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="6" x="-13.97" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="7" x="-11.43" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="8" x="-8.89" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="9" x="-6.35" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="10" x="-3.81" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="11" x="-1.27" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="12" x="1.27" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="13" x="3.81" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="14" x="6.35" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="15" x="8.89" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="16" x="11.43" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="17" x="13.97" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="18" x="16.51" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="19" x="19.05" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="20" x="21.59" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="21" x="24.13" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="22" x="26.67" y="-11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="23" x="-26.67" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="24" x="-24.13" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="25" x="-21.59" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="26" x="-19.05" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="27" x="-16.51" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="28" x="-13.97" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="29" x="-11.43" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="30" x="-8.89" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="31" x="-6.35" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="32" x="-3.81" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="33" x="-1.27" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="34" x="1.27" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="35" x="3.81" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="36" x="6.35" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="37" x="8.89" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="38" x="11.43" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="39" x="13.97" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="40" x="16.51" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="41" x="19.05" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="42" x="21.59" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="43" x="24.13" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="44" x="26.67" y="11.43" drill="1" diameter="1.7" shape="round"/>
<pad name="45" x="-26.67" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="46" x="-24.13" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="47" x="-21.59" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="48" x="-19.05" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="49" x="-16.51" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="50" x="-13.97" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="51" x="-11.43" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="52" x="-8.89" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="53" x="-6.35" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="54" x="-3.81" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="55" x="-1.27" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="56" x="1.27" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="57" x="3.81" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="58" x="6.35" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="59" x="8.89" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="60" x="11.43" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="61" x="13.97" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="62" x="16.51" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="63" x="19.05" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="64" x="21.59" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="65" x="24.13" y="13.97" drill="1" diameter="1.7" shape="round"/>
<pad name="66" x="26.67" y="13.97" drill="1" diameter="1.7" shape="round"/>
<wire x1="-35" y1="-14.3" x2="35" y2="-14.3" width="0.1" layer="51"/>
<wire x1="35" y1="-14.3" x2="35" y2="14.3" width="0.1" layer="51"/>
<wire x1="35" y1="14.3" x2="-35" y2="14.3" width="0.1" layer="51"/>
<wire x1="-35" y1="14.3" x2="-35" y2="-14.3" width="0.1" layer="51"/>
<text x="-35" y="14.7" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-35" y="-15.3" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="USB_C_GCT_4105">
<description>USB_C_GCT_4105</description>
<smd name="A1B12" x="-3.2" y="3.68" dx="0.6" dy="1.15" layer="1"/>
<smd name="A4B9" x="-2.4" y="3.68" dx="0.6" dy="1.15" layer="1"/>
<smd name="B8" x="-1.75" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="A5" x="-1.25" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="B7" x="-0.75" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="A6" x="-0.25" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="A7" x="0.25" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="B6" x="0.75" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="A8" x="1.25" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="B5" x="1.75" y="3.68" dx="0.3" dy="1.15" layer="1"/>
<smd name="B4A9" x="2.4" y="3.68" dx="0.6" dy="1.15" layer="1"/>
<smd name="B1A12" x="3.2" y="3.68" dx="0.6" dy="1.15" layer="1"/>
<pad name="S1" x="-4.32" y="3.105" drill="0.6" diameter="1" shape="long" rot="R90"/>
<wire x1="-4.32" y1="2.555" x2="-4.32" y2="3.655" width="0.6" layer="46"/>
<pad name="S2" x="4.32" y="3.105" drill="0.6" diameter="1" shape="long" rot="R90"/>
<wire x1="4.32" y1="2.555" x2="4.32" y2="3.655" width="0.6" layer="46"/>
<pad name="S3" x="-4.32" y="-1.075" drill="0.6" diameter="1" shape="long" rot="R90"/>
<wire x1="-4.32" y1="-1.475" x2="-4.32" y2="-0.675" width="0.6" layer="46"/>
<pad name="S4" x="4.32" y="-1.075" drill="0.6" diameter="1" shape="long" rot="R90"/>
<wire x1="4.32" y1="-1.475" x2="4.32" y2="-0.675" width="0.6" layer="46"/>
<hole x="-2.89" y="2.605" drill="0.65"/>
<hole x="2.89" y="2.605" drill="0.65"/>
<wire x1="-4.47" y1="-3.675" x2="4.47" y2="-3.675" width="0.1" layer="51"/>
<wire x1="4.47" y1="-3.675" x2="4.47" y2="3.675" width="0.1" layer="51"/>
<wire x1="4.47" y1="3.675" x2="-4.47" y2="3.675" width="0.1" layer="51"/>
<wire x1="-4.47" y1="3.675" x2="-4.47" y2="-3.675" width="0.1" layer="51"/>
<text x="-4.47" y="4.075" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-4.47" y="-4.675" size="0.6" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="IR-LED">
<wire x1="-5.08" y1="0" x2="-1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-1.5" x2="-1.27" y2="1.5" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.5" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="-1.27" y2="-1.5" width="0.254" layer="94"/>
<wire x1="1.27" y1="-1.5" x2="1.27" y2="1.5" width="0.254" layer="94"/>
<wire x1="-0.4" y1="1.7" x2="0.8" y2="2.4" width="0.254" layer="94"/>
<wire x1="0.6" y1="1.4" x2="1.8" y2="2.1" width="0.254" layer="94"/>
<wire x1="0.8" y1="2.4" x2="0.4" y2="2.4" width="0.254" layer="94"/>
<wire x1="1.8" y1="2.1" x2="1.4" y2="2.1" width="0.254" layer="94"/>
<pin name="A" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="K" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="FOTOTRANSISTOR">
<wire x1="-5.08" y1="0" x2="-2.8" y2="0" width="0.254" layer="94"/>
<wire x1="-2.8" y1="0" x2="-0.9" y2="1.3" width="0.254" layer="94"/>
<wire x1="-2" y1="1.3" x2="2" y2="1.3" width="0.254" layer="94"/>
<wire x1="0.9" y1="1.3" x2="2.8" y2="0" width="0.254" layer="94"/>
<wire x1="2.8" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="2.8" y1="0" x2="1.9" y2="0.1" width="0.254" layer="94"/>
<wire x1="2.8" y1="0" x2="2.3" y2="0.85" width="0.254" layer="94"/>
<wire x1="-1.5" y1="3" x2="-0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="-0.2" y1="3" x2="0.8" y2="1.9" width="0.254" layer="94"/>
<wire x1="-0.5" y1="1.9" x2="-1.1" y2="2.1" width="0.254" layer="94"/>
<wire x1="-0.5" y1="1.9" x2="-0.6" y2="2.5" width="0.254" layer="94"/>
<wire x1="0.8" y1="1.9" x2="0.2" y2="2.1" width="0.254" layer="94"/>
<wire x1="0.8" y1="1.9" x2="0.7" y2="2.5" width="0.254" layer="94"/>
<pin name="C" x="-7.62" y="0" length="short" direction="pas" visible="pin"/>
<pin name="E" x="7.62" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="CD74HC4067">
<wire x1="-12.7" y1="-20.32" x2="12.7" y2="-20.32" width="0.254" layer="94"/>
<wire x1="12.7" y1="-20.32" x2="12.7" y2="22.86" width="0.254" layer="94"/>
<wire x1="12.7" y1="22.86" x2="-12.7" y2="22.86" width="0.254" layer="94"/>
<wire x1="-12.7" y1="22.86" x2="-12.7" y2="-20.32" width="0.254" layer="94"/>
<pin name="I0" x="-15.24" y="20.32" length="short" direction="pas" visible="pin"/>
<pin name="I1" x="-15.24" y="17.78" length="short" direction="pas" visible="pin"/>
<pin name="I2" x="-15.24" y="15.24" length="short" direction="pas" visible="pin"/>
<pin name="I3" x="-15.24" y="12.7" length="short" direction="pas" visible="pin"/>
<pin name="I4" x="-15.24" y="10.16" length="short" direction="pas" visible="pin"/>
<pin name="I5" x="-15.24" y="7.62" length="short" direction="pas" visible="pin"/>
<pin name="I6" x="-15.24" y="5.08" length="short" direction="pas" visible="pin"/>
<pin name="I7" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="I8" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="I9" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<pin name="I10" x="-15.24" y="-5.08" length="short" direction="pas" visible="pin"/>
<pin name="I11" x="-15.24" y="-7.62" length="short" direction="pas" visible="pin"/>
<pin name="I12" x="-15.24" y="-10.16" length="short" direction="pas" visible="pin"/>
<pin name="I13" x="-15.24" y="-12.7" length="short" direction="pas" visible="pin"/>
<pin name="I14" x="-15.24" y="-15.24" length="short" direction="pas" visible="pin"/>
<pin name="I15" x="-15.24" y="-17.78" length="short" direction="pas" visible="pin"/>
<pin name="COM" x="15.24" y="20.32" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="S0" x="15.24" y="17.78" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="S1" x="15.24" y="15.24" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="S2" x="15.24" y="12.7" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="S3" x="15.24" y="10.16" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="/E" x="15.24" y="7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="VCC" x="15.24" y="5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="GND" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="23.46" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-22.22" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="R">
<wire x1="-5.08" y1="0" x2="-2.54" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-1" x2="2.54" y2="-1" width="0.254" layer="94"/>
<wire x1="2.54" y1="-1" x2="2.54" y2="1" width="0.254" layer="94"/>
<wire x1="2.54" y1="1" x2="-2.54" y2="1" width="0.254" layer="94"/>
<wire x1="-2.54" y1="1" x2="-2.54" y2="-1" width="0.254" layer="94"/>
<pin name="1" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="2" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="C">
<wire x1="-5.08" y1="0" x2="-0.5" y2="0" width="0.254" layer="94"/>
<wire x1="0.5" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-0.5" y1="-1.9" x2="-0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="0.5" y1="-1.9" x2="0.5" y2="1.9" width="0.254" layer="94"/>
<pin name="1" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="2" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="AO3400A">
<wire x1="-5.08" y1="-2.54" x2="5.08" y2="-2.54" width="0.254" layer="94"/>
<wire x1="5.08" y1="-2.54" x2="5.08" y2="5.08" width="0.254" layer="94"/>
<wire x1="5.08" y1="5.08" x2="-5.08" y2="5.08" width="0.254" layer="94"/>
<wire x1="-5.08" y1="5.08" x2="-5.08" y2="-2.54" width="0.254" layer="94"/>
<pin name="G" x="-7.62" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="D" x="7.62" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="S" x="7.62" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-5.08" y="5.68" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="ELKO">
<wire x1="-5.08" y1="0" x2="-0.5" y2="0" width="0.254" layer="94"/>
<wire x1="0.5" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-0.5" y1="-1.9" x2="-0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="0.5" y1="-1.9" x2="0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="-2.4" y1="0.8" x2="-1.4" y2="0.8" width="0.254" layer="94"/>
<wire x1="-1.9" y1="0.3" x2="-1.9" y2="1.3" width="0.254" layer="94"/>
<pin name="+" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="-" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="ELKO8">
<wire x1="-5.08" y1="0" x2="-0.5" y2="0" width="0.254" layer="94"/>
<wire x1="0.5" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-0.5" y1="-1.9" x2="-0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="0.5" y1="-1.9" x2="0.5" y2="1.9" width="0.254" layer="94"/>
<wire x1="-2.4" y1="0.8" x2="-1.4" y2="0.8" width="0.254" layer="94"/>
<wire x1="-1.9" y1="0.3" x2="-1.9" y2="1.3" width="0.254" layer="94"/>
<pin name="+" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="-" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="WANNE10">
<wire x1="-12.7" y1="-7.62" x2="12.7" y2="-7.62" width="0.254" layer="94"/>
<wire x1="12.7" y1="-7.62" x2="12.7" y2="7.62" width="0.254" layer="94"/>
<wire x1="12.7" y1="7.62" x2="-12.7" y2="7.62" width="0.254" layer="94"/>
<wire x1="-12.7" y1="7.62" x2="-12.7" y2="-7.62" width="0.254" layer="94"/>
<pin name="1" x="-15.24" y="5.08" length="short" direction="pas" visible="pin"/>
<pin name="2" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="3" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="4" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<pin name="5" x="-15.24" y="-5.08" length="short" direction="pas" visible="pin"/>
<pin name="6" x="15.24" y="5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="7" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="8" x="15.24" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="9" x="15.24" y="-2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="10" x="15.24" y="-5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="8.22" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-9.52" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="SERVO">
<wire x1="-12.7" y1="-5.08" x2="12.7" y2="-5.08" width="0.254" layer="94"/>
<wire x1="12.7" y1="-5.08" x2="12.7" y2="5.08" width="0.254" layer="94"/>
<wire x1="12.7" y1="5.08" x2="-12.7" y2="5.08" width="0.254" layer="94"/>
<wire x1="-12.7" y1="5.08" x2="-12.7" y2="-5.08" width="0.254" layer="94"/>
<pin name="GND" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="5V" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="SIG" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<text x="-12.7" y="5.68" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-6.98" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="DEVKIT">
<wire x1="-12.7" y1="-27.94" x2="12.7" y2="-27.94" width="0.254" layer="94"/>
<wire x1="12.7" y1="-27.94" x2="12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="12.7" y1="27.94" x2="-12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="-12.7" y1="27.94" x2="-12.7" y2="-27.94" width="0.254" layer="94"/>
<pin name="3V3" x="-15.24" y="25.4" length="short" direction="pas" visible="pin"/>
<pin name="RST" x="-15.24" y="22.86" length="short" direction="pas" visible="pin"/>
<pin name="IO4" x="-15.24" y="20.32" length="short" direction="pas" visible="pin"/>
<pin name="IO5" x="-15.24" y="17.78" length="short" direction="pas" visible="pin"/>
<pin name="IO6" x="-15.24" y="15.24" length="short" direction="pas" visible="pin"/>
<pin name="IO7" x="-15.24" y="12.7" length="short" direction="pas" visible="pin"/>
<pin name="IO15" x="-15.24" y="10.16" length="short" direction="pas" visible="pin"/>
<pin name="IO16" x="-15.24" y="7.62" length="short" direction="pas" visible="pin"/>
<pin name="IO17" x="-15.24" y="5.08" length="short" direction="pas" visible="pin"/>
<pin name="IO18" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="IO8" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="IO3" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<pin name="IO46" x="-15.24" y="-5.08" length="short" direction="pas" visible="pin"/>
<pin name="IO9" x="-15.24" y="-7.62" length="short" direction="pas" visible="pin"/>
<pin name="IO10" x="-15.24" y="-10.16" length="short" direction="pas" visible="pin"/>
<pin name="IO11" x="-15.24" y="-12.7" length="short" direction="pas" visible="pin"/>
<pin name="IO12" x="-15.24" y="-15.24" length="short" direction="pas" visible="pin"/>
<pin name="IO13" x="-15.24" y="-17.78" length="short" direction="pas" visible="pin"/>
<pin name="IO14" x="-15.24" y="-20.32" length="short" direction="pas" visible="pin"/>
<pin name="5V" x="-15.24" y="-22.86" length="short" direction="pas" visible="pin"/>
<pin name="GND" x="-15.24" y="-25.4" length="short" direction="pas" visible="pin"/>
<pin name="TX" x="15.24" y="25.4" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="RX" x="15.24" y="22.86" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO1" x="15.24" y="20.32" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO2" x="15.24" y="17.78" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO42" x="15.24" y="15.24" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO41" x="15.24" y="12.7" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO40" x="15.24" y="10.16" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO39" x="15.24" y="7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO38" x="15.24" y="5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO37" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO36" x="15.24" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO35" x="15.24" y="-2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO0" x="15.24" y="-5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO45" x="15.24" y="-7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO48" x="15.24" y="-10.16" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO47" x="15.24" y="-12.7" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO21" x="15.24" y="-15.24" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO20/D+" x="15.24" y="-17.78" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO19/D-" x="15.24" y="-20.32" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="28.54" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-29.84" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="USB-C">
<wire x1="-12.7" y1="-10.16" x2="12.7" y2="-10.16" width="0.254" layer="94"/>
<wire x1="12.7" y1="-10.16" x2="12.7" y2="10.16" width="0.254" layer="94"/>
<wire x1="12.7" y1="10.16" x2="-12.7" y2="10.16" width="0.254" layer="94"/>
<wire x1="-12.7" y1="10.16" x2="-12.7" y2="-10.16" width="0.254" layer="94"/>
<pin name="GND" x="-15.24" y="7.62" length="short" direction="pas" visible="pin"/>
<pin name="SHIELD" x="-15.24" y="5.08" length="short" direction="pas" visible="pin"/>
<pin name="VBUS" x="15.24" y="7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="CC1" x="15.24" y="5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="CC2" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="D+" x="15.24" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="D-" x="15.24" y="-2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="SBU1" x="15.24" y="-5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="SBU2" x="15.24" y="-7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="10.76" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-12.06" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="IR-LED" prefix="D" uservalue="yes">
<gates><gate name="G$1" symbol="IR-LED" x="0" y="0"/></gates>
<devices><device name="" package="LED3">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="K" pad="2"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="FOTOTRANSISTOR" prefix="Q" uservalue="yes">
<gates><gate name="G$1" symbol="FOTOTRANSISTOR" x="0" y="0"/></gates>
<devices><device name="" package="LED3">
<connects>
<connect gate="G$1" pin="C" pad="2"/>
<connect gate="G$1" pin="E" pad="1"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="CD74HC4067" prefix="U" uservalue="yes">
<gates><gate name="G$1" symbol="CD74HC4067" x="0" y="0"/></gates>
<devices><device name="" package="SOIC24W">
<connects>
<connect gate="G$1" pin="I0" pad="9"/>
<connect gate="G$1" pin="I1" pad="8"/>
<connect gate="G$1" pin="I2" pad="7"/>
<connect gate="G$1" pin="I3" pad="6"/>
<connect gate="G$1" pin="I4" pad="5"/>
<connect gate="G$1" pin="I5" pad="4"/>
<connect gate="G$1" pin="I6" pad="3"/>
<connect gate="G$1" pin="I7" pad="2"/>
<connect gate="G$1" pin="I8" pad="23"/>
<connect gate="G$1" pin="I9" pad="22"/>
<connect gate="G$1" pin="I10" pad="21"/>
<connect gate="G$1" pin="I11" pad="20"/>
<connect gate="G$1" pin="I12" pad="19"/>
<connect gate="G$1" pin="I13" pad="18"/>
<connect gate="G$1" pin="I14" pad="17"/>
<connect gate="G$1" pin="I15" pad="16"/>
<connect gate="G$1" pin="COM" pad="1"/>
<connect gate="G$1" pin="S0" pad="10"/>
<connect gate="G$1" pin="S1" pad="11"/>
<connect gate="G$1" pin="S2" pad="14"/>
<connect gate="G$1" pin="S3" pad="13"/>
<connect gate="G$1" pin="/E" pad="15"/>
<connect gate="G$1" pin="VCC" pad="24"/>
<connect gate="G$1" pin="GND" pad="12"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="R" prefix="R" uservalue="yes">
<gates><gate name="G$1" symbol="R" x="0" y="0"/></gates>
<devices><device name="" package="R0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies><technology name=""></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="C" prefix="C" uservalue="yes">
<gates><gate name="G$1" symbol="C" x="0" y="0"/></gates>
<devices><device name="" package="C0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies><technology name=""></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="AO3400A" prefix="Q" uservalue="yes">
<gates><gate name="G$1" symbol="AO3400A" x="0" y="0"/></gates>
<devices><device name="" package="SOT23">
<connects>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="ELKO" prefix="C" uservalue="yes">
<gates><gate name="G$1" symbol="ELKO" x="0" y="0"/></gates>
<devices><device name="" package="ELKO_D6">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="2"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="ELKO8" prefix="C" uservalue="yes">
<gates><gate name="G$1" symbol="ELKO8" x="0" y="0"/></gates>
<devices><device name="" package="ELKO_D8">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="2"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="WANNE10" prefix="J" uservalue="yes">
<gates><gate name="G$1" symbol="WANNE10" x="0" y="0"/></gates>
<devices><device name="" package="WANNE_2X5">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
<connect gate="G$1" pin="7" pad="7"/>
<connect gate="G$1" pin="8" pad="8"/>
<connect gate="G$1" pin="9" pad="9"/>
<connect gate="G$1" pin="10" pad="10"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="SERVO" prefix="J" uservalue="yes">
<gates><gate name="G$1" symbol="SERVO" x="0" y="0"/></gates>
<devices><device name="" package="STIFTE_1X3">
<connects>
<connect gate="G$1" pin="GND" pad="1"/>
<connect gate="G$1" pin="5V" pad="2"/>
<connect gate="G$1" pin="SIG" pad="3"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="DEVKIT" prefix="U" uservalue="yes">
<gates><gate name="G$1" symbol="DEVKIT" x="0" y="0"/></gates>
<devices><device name="" package="DEVKIT_S3">
<connects>
<connect gate="G$1" pin="3V3" pad="1 2"/>
<connect gate="G$1" pin="RST" pad="3"/>
<connect gate="G$1" pin="IO4" pad="4"/>
<connect gate="G$1" pin="IO5" pad="5"/>
<connect gate="G$1" pin="IO6" pad="6"/>
<connect gate="G$1" pin="IO7" pad="7"/>
<connect gate="G$1" pin="IO15" pad="8"/>
<connect gate="G$1" pin="IO16" pad="9"/>
<connect gate="G$1" pin="IO17" pad="10"/>
<connect gate="G$1" pin="IO18" pad="11"/>
<connect gate="G$1" pin="IO8" pad="12"/>
<connect gate="G$1" pin="IO3" pad="13"/>
<connect gate="G$1" pin="IO46" pad="14"/>
<connect gate="G$1" pin="IO9" pad="15"/>
<connect gate="G$1" pin="IO10" pad="16"/>
<connect gate="G$1" pin="IO11" pad="17"/>
<connect gate="G$1" pin="IO12" pad="18"/>
<connect gate="G$1" pin="IO13" pad="19"/>
<connect gate="G$1" pin="IO14" pad="20"/>
<connect gate="G$1" pin="5V" pad="21"/>
<connect gate="G$1" pin="GND" pad="22 23 43 44 45 65 66"/>
<connect gate="G$1" pin="TX" pad="24 46"/>
<connect gate="G$1" pin="RX" pad="25 47"/>
<connect gate="G$1" pin="IO1" pad="26 48"/>
<connect gate="G$1" pin="IO2" pad="27 49"/>
<connect gate="G$1" pin="IO42" pad="28 50"/>
<connect gate="G$1" pin="IO41" pad="29 51"/>
<connect gate="G$1" pin="IO40" pad="30 52"/>
<connect gate="G$1" pin="IO39" pad="31 53"/>
<connect gate="G$1" pin="IO38" pad="32 54"/>
<connect gate="G$1" pin="IO37" pad="33 55"/>
<connect gate="G$1" pin="IO36" pad="34 56"/>
<connect gate="G$1" pin="IO35" pad="35 57"/>
<connect gate="G$1" pin="IO0" pad="36 58"/>
<connect gate="G$1" pin="IO45" pad="37 59"/>
<connect gate="G$1" pin="IO48" pad="38 60"/>
<connect gate="G$1" pin="IO47" pad="39 61"/>
<connect gate="G$1" pin="IO21" pad="40 62"/>
<connect gate="G$1" pin="IO20/D+" pad="41 63"/>
<connect gate="G$1" pin="IO19/D-" pad="42 64"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="USB-C" prefix="J" uservalue="yes">
<gates><gate name="G$1" symbol="USB-C" x="0" y="0"/></gates>
<devices><device name="" package="USB_C_GCT_4105">
<connects>
<connect gate="G$1" pin="GND" pad="A1B12 B1A12"/>
<connect gate="G$1" pin="SHIELD" pad="S1 S2 S3 S4"/>
<connect gate="G$1" pin="VBUS" pad="A4B9 B4A9"/>
<connect gate="G$1" pin="CC1" pad="A5"/>
<connect gate="G$1" pin="CC2" pad="B5"/>
<connect gate="G$1" pin="D+" pad="A6 B6"/>
<connect gate="G$1" pin="D-" pad="A7 B7"/>
<connect gate="G$1" pin="SBU1" pad="A8"/>
<connect gate="G$1" pin="SBU2" pad="B8"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes/>
<variantdefs/>
<classes><class number="0" name="default" width="0" drill="0"/></classes>
<parts>
<part name="D1" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q1" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R1" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R17" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D2" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q2" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R2" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D3" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q3" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R3" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R18" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D4" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q4" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R4" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D5" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q5" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R5" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R19" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D6" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q6" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R6" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D7" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q7" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R7" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R20" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D8" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q8" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R8" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D9" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q9" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R9" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R21" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D10" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q10" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R10" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D11" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q11" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R11" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R22" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D12" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q12" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R12" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D13" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q13" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R13" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R23" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D14" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q14" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R14" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="D15" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q15" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R15" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="R24" library="Kugelplatte" deviceset="R" device="" value="120"></part>
<part name="D16" library="Kugelplatte" deviceset="IR-LED" device="" value="TSAL4400"></part>
<part name="Q16" library="Kugelplatte" deviceset="FOTOTRANSISTOR" device="" value="TEFT4300"></part>
<part name="R16" library="Kugelplatte" deviceset="R" device="" value="2k2"></part>
<part name="U1" library="Kugelplatte" deviceset="CD74HC4067" device="" value="CD74HC4067M96"></part>
<part name="C1" library="Kugelplatte" deviceset="C" device="" value="100nF"></part>
<part name="Q17" library="Kugelplatte" deviceset="AO3400A" device="" value="AO3400A"></part>
<part name="R25" library="Kugelplatte" deviceset="R" device="" value="100"></part>
<part name="R26" library="Kugelplatte" deviceset="R" device="" value="100k"></part>
<part name="C2" library="Kugelplatte" deviceset="ELKO" device="" value="100uF 16V"></part>
<part name="J1" library="Kugelplatte" deviceset="WANNE10" device="" value="Wannenstecker 2x5"></part>
</parts>
<sheets><sheet>
<plain>
<text x="0" y="5.08" size="3.81" layer="97">Lichtsensoren</text>
<text x="0" y="-116.84" size="3.81" layer="97">IR-LEDs</text>
<text x="0" y="-220.98" size="3.81" layer="97">Umschalter und Stecker</text>
</plain>
<instances>
<instance part="Q1" gate="G$1" x="25.4" y="-7.62" smashed="yes"><attribute name="NAME" x="20.32" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q2" gate="G$1" x="76.2" y="-7.62" smashed="yes"><attribute name="NAME" x="71.12" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q3" gate="G$1" x="127" y="-7.62" smashed="yes"><attribute name="NAME" x="121.92" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q4" gate="G$1" x="177.8" y="-7.62" smashed="yes"><attribute name="NAME" x="172.72" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q5" gate="G$1" x="228.6" y="-7.62" smashed="yes"><attribute name="NAME" x="223.52" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q6" gate="G$1" x="279.4" y="-7.62" smashed="yes"><attribute name="NAME" x="274.32" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q7" gate="G$1" x="330.2" y="-7.62" smashed="yes"><attribute name="NAME" x="325.12" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="Q8" gate="G$1" x="25.4" y="-27.94" smashed="yes"><attribute name="NAME" x="20.32" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q9" gate="G$1" x="76.2" y="-27.94" smashed="yes"><attribute name="NAME" x="71.12" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q10" gate="G$1" x="127" y="-27.94" smashed="yes"><attribute name="NAME" x="121.92" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q11" gate="G$1" x="177.8" y="-27.94" smashed="yes"><attribute name="NAME" x="172.72" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q12" gate="G$1" x="228.6" y="-27.94" smashed="yes"><attribute name="NAME" x="223.52" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q13" gate="G$1" x="279.4" y="-27.94" smashed="yes"><attribute name="NAME" x="274.32" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q14" gate="G$1" x="330.2" y="-27.94" smashed="yes"><attribute name="NAME" x="325.12" y="-24.8" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-32.38" size="1.27" layer="96"/></instance>
<instance part="Q15" gate="G$1" x="25.4" y="-48.26" smashed="yes"><attribute name="NAME" x="20.32" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="Q16" gate="G$1" x="76.2" y="-48.26" smashed="yes"><attribute name="NAME" x="71.12" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R1" gate="G$1" x="127" y="-48.26" smashed="yes"><attribute name="NAME" x="121.92" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R2" gate="G$1" x="177.8" y="-48.26" smashed="yes"><attribute name="NAME" x="172.72" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R3" gate="G$1" x="228.6" y="-48.26" smashed="yes"><attribute name="NAME" x="223.52" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R4" gate="G$1" x="279.4" y="-48.26" smashed="yes"><attribute name="NAME" x="274.32" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R5" gate="G$1" x="330.2" y="-48.26" smashed="yes"><attribute name="NAME" x="325.12" y="-45.12" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-52.7" size="1.27" layer="96"/></instance>
<instance part="R6" gate="G$1" x="25.4" y="-68.58" smashed="yes"><attribute name="NAME" x="20.32" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R7" gate="G$1" x="76.2" y="-68.58" smashed="yes"><attribute name="NAME" x="71.12" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R8" gate="G$1" x="127" y="-68.58" smashed="yes"><attribute name="NAME" x="121.92" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R9" gate="G$1" x="177.8" y="-68.58" smashed="yes"><attribute name="NAME" x="172.72" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R10" gate="G$1" x="228.6" y="-68.58" smashed="yes"><attribute name="NAME" x="223.52" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R11" gate="G$1" x="279.4" y="-68.58" smashed="yes"><attribute name="NAME" x="274.32" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R12" gate="G$1" x="330.2" y="-68.58" smashed="yes"><attribute name="NAME" x="325.12" y="-65.44" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-73.02" size="1.27" layer="96"/></instance>
<instance part="R13" gate="G$1" x="25.4" y="-88.9" smashed="yes"><attribute name="NAME" x="20.32" y="-85.76" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-93.34" size="1.27" layer="96"/></instance>
<instance part="R14" gate="G$1" x="76.2" y="-88.9" smashed="yes"><attribute name="NAME" x="71.12" y="-85.76" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-93.34" size="1.27" layer="96"/></instance>
<instance part="R15" gate="G$1" x="127" y="-88.9" smashed="yes"><attribute name="NAME" x="121.92" y="-85.76" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-93.34" size="1.27" layer="96"/></instance>
<instance part="R16" gate="G$1" x="177.8" y="-88.9" smashed="yes"><attribute name="NAME" x="172.72" y="-85.76" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-93.34" size="1.27" layer="96"/></instance>
<instance part="D1" gate="G$1" x="25.4" y="-129.54" smashed="yes"><attribute name="NAME" x="20.32" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D2" gate="G$1" x="76.2" y="-129.54" smashed="yes"><attribute name="NAME" x="71.12" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D3" gate="G$1" x="127" y="-129.54" smashed="yes"><attribute name="NAME" x="121.92" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D4" gate="G$1" x="177.8" y="-129.54" smashed="yes"><attribute name="NAME" x="172.72" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D5" gate="G$1" x="228.6" y="-129.54" smashed="yes"><attribute name="NAME" x="223.52" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D6" gate="G$1" x="279.4" y="-129.54" smashed="yes"><attribute name="NAME" x="274.32" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D7" gate="G$1" x="330.2" y="-129.54" smashed="yes"><attribute name="NAME" x="325.12" y="-126.4" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-133.98" size="1.27" layer="96"/></instance>
<instance part="D8" gate="G$1" x="25.4" y="-149.86" smashed="yes"><attribute name="NAME" x="20.32" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D9" gate="G$1" x="76.2" y="-149.86" smashed="yes"><attribute name="NAME" x="71.12" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D10" gate="G$1" x="127" y="-149.86" smashed="yes"><attribute name="NAME" x="121.92" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D11" gate="G$1" x="177.8" y="-149.86" smashed="yes"><attribute name="NAME" x="172.72" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D12" gate="G$1" x="228.6" y="-149.86" smashed="yes"><attribute name="NAME" x="223.52" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D13" gate="G$1" x="279.4" y="-149.86" smashed="yes"><attribute name="NAME" x="274.32" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D14" gate="G$1" x="330.2" y="-149.86" smashed="yes"><attribute name="NAME" x="325.12" y="-146.72" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-154.3" size="1.27" layer="96"/></instance>
<instance part="D15" gate="G$1" x="25.4" y="-170.18" smashed="yes"><attribute name="NAME" x="20.32" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="D16" gate="G$1" x="76.2" y="-170.18" smashed="yes"><attribute name="NAME" x="71.12" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R17" gate="G$1" x="127" y="-170.18" smashed="yes"><attribute name="NAME" x="121.92" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R18" gate="G$1" x="177.8" y="-170.18" smashed="yes"><attribute name="NAME" x="172.72" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R19" gate="G$1" x="228.6" y="-170.18" smashed="yes"><attribute name="NAME" x="223.52" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R20" gate="G$1" x="279.4" y="-170.18" smashed="yes"><attribute name="NAME" x="274.32" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R21" gate="G$1" x="330.2" y="-170.18" smashed="yes"><attribute name="NAME" x="325.12" y="-167.04" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-174.62" size="1.27" layer="96"/></instance>
<instance part="R22" gate="G$1" x="25.4" y="-190.5" smashed="yes"><attribute name="NAME" x="20.32" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="R23" gate="G$1" x="76.2" y="-190.5" smashed="yes"><attribute name="NAME" x="71.12" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="71.12" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="R24" gate="G$1" x="127" y="-190.5" smashed="yes"><attribute name="NAME" x="121.92" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="121.92" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="Q17" gate="G$1" x="177.8" y="-193.04" smashed="yes"><attribute name="NAME" x="172.72" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="172.72" y="-197.48" size="1.27" layer="96"/></instance>
<instance part="R25" gate="G$1" x="228.6" y="-190.5" smashed="yes"><attribute name="NAME" x="223.52" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="223.52" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="R26" gate="G$1" x="279.4" y="-190.5" smashed="yes"><attribute name="NAME" x="274.32" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="274.32" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="C2" gate="G$1" x="330.2" y="-190.5" smashed="yes"><attribute name="NAME" x="325.12" y="-187.36" size="1.778" layer="95"/><attribute name="VALUE" x="325.12" y="-194.94" size="1.27" layer="96"/></instance>
<instance part="U1" gate="G$1" x="33.02" y="-254" smashed="yes"><attribute name="NAME" x="20.32" y="-230.54" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-276.22" size="1.27" layer="96"/></instance>
<instance part="C1" gate="G$1" x="91.44" y="-233.68" smashed="yes"><attribute name="NAME" x="86.36" y="-230.54" size="1.778" layer="95"/><attribute name="VALUE" x="86.36" y="-238.12" size="1.27" layer="96"/></instance>
<instance part="J1" gate="G$1" x="149.86" y="-238.76" smashed="yes"><attribute name="NAME" x="137.16" y="-230.54" size="1.778" layer="95"/><attribute name="VALUE" x="137.16" y="-248.28" size="1.27" layer="96"/></instance>
</instances>
<busses/>
<nets>
<net name="L0A" class="0">
<segment><pinref part="D1" gate="G$1" pin="A"/><wire x1="17.78" y1="-129.54" x2="12.7" y2="-129.54" width="0.1524" layer="91"/><label x="12.7" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R17" gate="G$1" pin="1"/><wire x1="119.38" y1="-170.18" x2="114.3" y2="-170.18" width="0.1524" layer="91"/><label x="114.3" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L0M" class="0">
<segment><pinref part="D1" gate="G$1" pin="K"/><wire x1="33.02" y1="-129.54" x2="38.1" y2="-129.54" width="0.1524" layer="91"/><label x="38.1" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D2" gate="G$1" pin="A"/><wire x1="68.58" y1="-129.54" x2="63.5" y2="-129.54" width="0.1524" layer="91"/><label x="63.5" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="3V3" class="0">
<segment><pinref part="Q1" gate="G$1" pin="C"/><wire x1="17.78" y1="-7.62" x2="12.7" y2="-7.62" width="0.1524" layer="91"/><label x="12.7" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q2" gate="G$1" pin="C"/><wire x1="68.58" y1="-7.62" x2="63.5" y2="-7.62" width="0.1524" layer="91"/><label x="63.5" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q3" gate="G$1" pin="C"/><wire x1="119.38" y1="-7.62" x2="114.3" y2="-7.62" width="0.1524" layer="91"/><label x="114.3" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q4" gate="G$1" pin="C"/><wire x1="170.18" y1="-7.62" x2="165.1" y2="-7.62" width="0.1524" layer="91"/><label x="165.1" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q5" gate="G$1" pin="C"/><wire x1="220.98" y1="-7.62" x2="215.9" y2="-7.62" width="0.1524" layer="91"/><label x="215.9" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q6" gate="G$1" pin="C"/><wire x1="271.78" y1="-7.62" x2="266.7" y2="-7.62" width="0.1524" layer="91"/><label x="266.7" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q7" gate="G$1" pin="C"/><wire x1="322.58" y1="-7.62" x2="317.5" y2="-7.62" width="0.1524" layer="91"/><label x="317.5" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q8" gate="G$1" pin="C"/><wire x1="17.78" y1="-27.94" x2="12.7" y2="-27.94" width="0.1524" layer="91"/><label x="12.7" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q9" gate="G$1" pin="C"/><wire x1="68.58" y1="-27.94" x2="63.5" y2="-27.94" width="0.1524" layer="91"/><label x="63.5" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q10" gate="G$1" pin="C"/><wire x1="119.38" y1="-27.94" x2="114.3" y2="-27.94" width="0.1524" layer="91"/><label x="114.3" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q11" gate="G$1" pin="C"/><wire x1="170.18" y1="-27.94" x2="165.1" y2="-27.94" width="0.1524" layer="91"/><label x="165.1" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q12" gate="G$1" pin="C"/><wire x1="220.98" y1="-27.94" x2="215.9" y2="-27.94" width="0.1524" layer="91"/><label x="215.9" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q13" gate="G$1" pin="C"/><wire x1="271.78" y1="-27.94" x2="266.7" y2="-27.94" width="0.1524" layer="91"/><label x="266.7" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q14" gate="G$1" pin="C"/><wire x1="322.58" y1="-27.94" x2="317.5" y2="-27.94" width="0.1524" layer="91"/><label x="317.5" y="-27.94" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q15" gate="G$1" pin="C"/><wire x1="17.78" y1="-48.26" x2="12.7" y2="-48.26" width="0.1524" layer="91"/><label x="12.7" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q16" gate="G$1" pin="C"/><wire x1="68.58" y1="-48.26" x2="63.5" y2="-48.26" width="0.1524" layer="91"/><label x="63.5" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="VCC"/><wire x1="48.26" y1="-248.92" x2="53.34" y2="-248.92" width="0.1524" layer="91"/><label x="53.34" y="-248.92" size="1.27" layer="95"/></segment>
<segment><pinref part="C1" gate="G$1" pin="2"/><wire x1="99.06" y1="-233.68" x2="104.14" y2="-233.68" width="0.1524" layer="91"/><label x="104.14" y="-233.68" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="6"/><wire x1="165.1" y1="-233.68" x2="170.18" y2="-233.68" width="0.1524" layer="91"/><label x="170.18" y="-233.68" size="1.27" layer="95"/></segment>
</net>
<net name="P0" class="0">
<segment><pinref part="Q1" gate="G$1" pin="E"/><wire x1="33.02" y1="-7.62" x2="38.1" y2="-7.62" width="0.1524" layer="91"/><label x="38.1" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R1" gate="G$1" pin="1"/><wire x1="119.38" y1="-48.26" x2="114.3" y2="-48.26" width="0.1524" layer="91"/><label x="114.3" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I0"/><wire x1="17.78" y1="-233.68" x2="12.7" y2="-233.68" width="0.1524" layer="91"/><label x="12.7" y="-233.68" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="GND" class="0">
<segment><pinref part="R1" gate="G$1" pin="2"/><wire x1="134.62" y1="-48.26" x2="139.7" y2="-48.26" width="0.1524" layer="91"/><label x="139.7" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R2" gate="G$1" pin="2"/><wire x1="185.42" y1="-48.26" x2="190.5" y2="-48.26" width="0.1524" layer="91"/><label x="190.5" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R3" gate="G$1" pin="2"/><wire x1="236.22" y1="-48.26" x2="241.3" y2="-48.26" width="0.1524" layer="91"/><label x="241.3" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R4" gate="G$1" pin="2"/><wire x1="287.02" y1="-48.26" x2="292.1" y2="-48.26" width="0.1524" layer="91"/><label x="292.1" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R5" gate="G$1" pin="1"/><wire x1="322.58" y1="-48.26" x2="317.5" y2="-48.26" width="0.1524" layer="91"/><label x="317.5" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R6" gate="G$1" pin="1"/><wire x1="17.78" y1="-68.58" x2="12.7" y2="-68.58" width="0.1524" layer="91"/><label x="12.7" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R7" gate="G$1" pin="1"/><wire x1="68.58" y1="-68.58" x2="63.5" y2="-68.58" width="0.1524" layer="91"/><label x="63.5" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R8" gate="G$1" pin="1"/><wire x1="119.38" y1="-68.58" x2="114.3" y2="-68.58" width="0.1524" layer="91"/><label x="114.3" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R9" gate="G$1" pin="2"/><wire x1="185.42" y1="-68.58" x2="190.5" y2="-68.58" width="0.1524" layer="91"/><label x="190.5" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="R10" gate="G$1" pin="2"/><wire x1="236.22" y1="-68.58" x2="241.3" y2="-68.58" width="0.1524" layer="91"/><label x="241.3" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="R11" gate="G$1" pin="2"/><wire x1="287.02" y1="-68.58" x2="292.1" y2="-68.58" width="0.1524" layer="91"/><label x="292.1" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="R12" gate="G$1" pin="2"/><wire x1="337.82" y1="-68.58" x2="342.9" y2="-68.58" width="0.1524" layer="91"/><label x="342.9" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="R13" gate="G$1" pin="1"/><wire x1="17.78" y1="-88.9" x2="12.7" y2="-88.9" width="0.1524" layer="91"/><label x="12.7" y="-88.9" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R14" gate="G$1" pin="1"/><wire x1="68.58" y1="-88.9" x2="63.5" y2="-88.9" width="0.1524" layer="91"/><label x="63.5" y="-88.9" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R15" gate="G$1" pin="1"/><wire x1="119.38" y1="-88.9" x2="114.3" y2="-88.9" width="0.1524" layer="91"/><label x="114.3" y="-88.9" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R16" gate="G$1" pin="1"/><wire x1="170.18" y1="-88.9" x2="165.1" y2="-88.9" width="0.1524" layer="91"/><label x="165.1" y="-88.9" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="/E"/><wire x1="48.26" y1="-246.38" x2="53.34" y2="-246.38" width="0.1524" layer="91"/><label x="53.34" y="-246.38" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="GND"/><wire x1="48.26" y1="-251.46" x2="53.34" y2="-251.46" width="0.1524" layer="91"/><label x="53.34" y="-251.46" size="1.27" layer="95"/></segment>
<segment><pinref part="C1" gate="G$1" pin="1"/><wire x1="83.82" y1="-233.68" x2="78.74" y2="-233.68" width="0.1524" layer="91"/><label x="78.74" y="-233.68" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="Q17" gate="G$1" pin="S"/><wire x1="185.42" y1="-193.04" x2="190.5" y2="-193.04" width="0.1524" layer="91"/><label x="190.5" y="-193.04" size="1.27" layer="95"/></segment>
<segment><pinref part="R26" gate="G$1" pin="2"/><wire x1="287.02" y1="-190.5" x2="292.1" y2="-190.5" width="0.1524" layer="91"/><label x="292.1" y="-190.5" size="1.27" layer="95"/></segment>
<segment><pinref part="C2" gate="G$1" pin="-"/><wire x1="337.82" y1="-190.5" x2="342.9" y2="-190.5" width="0.1524" layer="91"/><label x="342.9" y="-190.5" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="3"/><wire x1="134.62" y1="-238.76" x2="129.54" y2="-238.76" width="0.1524" layer="91"/><label x="129.54" y="-238.76" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="5"/><wire x1="134.62" y1="-243.84" x2="129.54" y2="-243.84" width="0.1524" layer="91"/><label x="129.54" y="-243.84" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="5V" class="0">
<segment><pinref part="R17" gate="G$1" pin="2"/><wire x1="134.62" y1="-170.18" x2="139.7" y2="-170.18" width="0.1524" layer="91"/><label x="139.7" y="-170.18" size="1.27" layer="95"/></segment>
<segment><pinref part="R18" gate="G$1" pin="2"/><wire x1="185.42" y1="-170.18" x2="190.5" y2="-170.18" width="0.1524" layer="91"/><label x="190.5" y="-170.18" size="1.27" layer="95"/></segment>
<segment><pinref part="R19" gate="G$1" pin="1"/><wire x1="220.98" y1="-170.18" x2="215.9" y2="-170.18" width="0.1524" layer="91"/><label x="215.9" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R20" gate="G$1" pin="1"/><wire x1="271.78" y1="-170.18" x2="266.7" y2="-170.18" width="0.1524" layer="91"/><label x="266.7" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R21" gate="G$1" pin="2"/><wire x1="337.82" y1="-170.18" x2="342.9" y2="-170.18" width="0.1524" layer="91"/><label x="342.9" y="-170.18" size="1.27" layer="95"/></segment>
<segment><pinref part="R22" gate="G$1" pin="2"/><wire x1="33.02" y1="-190.5" x2="38.1" y2="-190.5" width="0.1524" layer="91"/><label x="38.1" y="-190.5" size="1.27" layer="95"/></segment>
<segment><pinref part="R23" gate="G$1" pin="1"/><wire x1="68.58" y1="-190.5" x2="63.5" y2="-190.5" width="0.1524" layer="91"/><label x="63.5" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R24" gate="G$1" pin="1"/><wire x1="119.38" y1="-190.5" x2="114.3" y2="-190.5" width="0.1524" layer="91"/><label x="114.3" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C2" gate="G$1" pin="+"/><wire x1="322.58" y1="-190.5" x2="317.5" y2="-190.5" width="0.1524" layer="91"/><label x="317.5" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="1"/><wire x1="134.62" y1="-233.68" x2="129.54" y2="-233.68" width="0.1524" layer="91"/><label x="129.54" y="-233.68" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="LED_K" class="0">
<segment><pinref part="D2" gate="G$1" pin="K"/><wire x1="83.82" y1="-129.54" x2="88.9" y2="-129.54" width="0.1524" layer="91"/><label x="88.9" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D4" gate="G$1" pin="K"/><wire x1="185.42" y1="-129.54" x2="190.5" y2="-129.54" width="0.1524" layer="91"/><label x="190.5" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D6" gate="G$1" pin="K"/><wire x1="287.02" y1="-129.54" x2="292.1" y2="-129.54" width="0.1524" layer="91"/><label x="292.1" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D8" gate="G$1" pin="K"/><wire x1="33.02" y1="-149.86" x2="38.1" y2="-149.86" width="0.1524" layer="91"/><label x="38.1" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D10" gate="G$1" pin="K"/><wire x1="134.62" y1="-149.86" x2="139.7" y2="-149.86" width="0.1524" layer="91"/><label x="139.7" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D12" gate="G$1" pin="K"/><wire x1="236.22" y1="-149.86" x2="241.3" y2="-149.86" width="0.1524" layer="91"/><label x="241.3" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D14" gate="G$1" pin="K"/><wire x1="337.82" y1="-149.86" x2="342.9" y2="-149.86" width="0.1524" layer="91"/><label x="342.9" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D16" gate="G$1" pin="K"/><wire x1="83.82" y1="-170.18" x2="88.9" y2="-170.18" width="0.1524" layer="91"/><label x="88.9" y="-170.18" size="1.27" layer="95"/></segment>
<segment><pinref part="Q17" gate="G$1" pin="D"/><wire x1="185.42" y1="-190.5" x2="190.5" y2="-190.5" width="0.1524" layer="91"/><label x="190.5" y="-190.5" size="1.27" layer="95"/></segment>
</net>
<net name="P1" class="0">
<segment><pinref part="Q2" gate="G$1" pin="E"/><wire x1="83.82" y1="-7.62" x2="88.9" y2="-7.62" width="0.1524" layer="91"/><label x="88.9" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R2" gate="G$1" pin="1"/><wire x1="170.18" y1="-48.26" x2="165.1" y2="-48.26" width="0.1524" layer="91"/><label x="165.1" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I1"/><wire x1="17.78" y1="-236.22" x2="12.7" y2="-236.22" width="0.1524" layer="91"/><label x="12.7" y="-236.22" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L1A" class="0">
<segment><pinref part="D3" gate="G$1" pin="A"/><wire x1="119.38" y1="-129.54" x2="114.3" y2="-129.54" width="0.1524" layer="91"/><label x="114.3" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R18" gate="G$1" pin="1"/><wire x1="170.18" y1="-170.18" x2="165.1" y2="-170.18" width="0.1524" layer="91"/><label x="165.1" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L1M" class="0">
<segment><pinref part="D3" gate="G$1" pin="K"/><wire x1="134.62" y1="-129.54" x2="139.7" y2="-129.54" width="0.1524" layer="91"/><label x="139.7" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D4" gate="G$1" pin="A"/><wire x1="170.18" y1="-129.54" x2="165.1" y2="-129.54" width="0.1524" layer="91"/><label x="165.1" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P2" class="0">
<segment><pinref part="Q3" gate="G$1" pin="E"/><wire x1="134.62" y1="-7.62" x2="139.7" y2="-7.62" width="0.1524" layer="91"/><label x="139.7" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R3" gate="G$1" pin="1"/><wire x1="220.98" y1="-48.26" x2="215.9" y2="-48.26" width="0.1524" layer="91"/><label x="215.9" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I2"/><wire x1="17.78" y1="-238.76" x2="12.7" y2="-238.76" width="0.1524" layer="91"/><label x="12.7" y="-238.76" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P3" class="0">
<segment><pinref part="Q4" gate="G$1" pin="E"/><wire x1="185.42" y1="-7.62" x2="190.5" y2="-7.62" width="0.1524" layer="91"/><label x="190.5" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R4" gate="G$1" pin="1"/><wire x1="271.78" y1="-48.26" x2="266.7" y2="-48.26" width="0.1524" layer="91"/><label x="266.7" y="-48.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I3"/><wire x1="17.78" y1="-241.3" x2="12.7" y2="-241.3" width="0.1524" layer="91"/><label x="12.7" y="-241.3" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L2A" class="0">
<segment><pinref part="D5" gate="G$1" pin="A"/><wire x1="220.98" y1="-129.54" x2="215.9" y2="-129.54" width="0.1524" layer="91"/><label x="215.9" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R19" gate="G$1" pin="2"/><wire x1="236.22" y1="-170.18" x2="241.3" y2="-170.18" width="0.1524" layer="91"/><label x="241.3" y="-170.18" size="1.27" layer="95"/></segment>
</net>
<net name="L2M" class="0">
<segment><pinref part="D5" gate="G$1" pin="K"/><wire x1="236.22" y1="-129.54" x2="241.3" y2="-129.54" width="0.1524" layer="91"/><label x="241.3" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D6" gate="G$1" pin="A"/><wire x1="271.78" y1="-129.54" x2="266.7" y2="-129.54" width="0.1524" layer="91"/><label x="266.7" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P4" class="0">
<segment><pinref part="Q5" gate="G$1" pin="E"/><wire x1="236.22" y1="-7.62" x2="241.3" y2="-7.62" width="0.1524" layer="91"/><label x="241.3" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R5" gate="G$1" pin="2"/><wire x1="337.82" y1="-48.26" x2="342.9" y2="-48.26" width="0.1524" layer="91"/><label x="342.9" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I4"/><wire x1="17.78" y1="-243.84" x2="12.7" y2="-243.84" width="0.1524" layer="91"/><label x="12.7" y="-243.84" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P5" class="0">
<segment><pinref part="Q6" gate="G$1" pin="E"/><wire x1="287.02" y1="-7.62" x2="292.1" y2="-7.62" width="0.1524" layer="91"/><label x="292.1" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R6" gate="G$1" pin="2"/><wire x1="33.02" y1="-68.58" x2="38.1" y2="-68.58" width="0.1524" layer="91"/><label x="38.1" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I5"/><wire x1="17.78" y1="-246.38" x2="12.7" y2="-246.38" width="0.1524" layer="91"/><label x="12.7" y="-246.38" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L3A" class="0">
<segment><pinref part="D7" gate="G$1" pin="A"/><wire x1="322.58" y1="-129.54" x2="317.5" y2="-129.54" width="0.1524" layer="91"/><label x="317.5" y="-129.54" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R20" gate="G$1" pin="2"/><wire x1="287.02" y1="-170.18" x2="292.1" y2="-170.18" width="0.1524" layer="91"/><label x="292.1" y="-170.18" size="1.27" layer="95"/></segment>
</net>
<net name="L3M" class="0">
<segment><pinref part="D7" gate="G$1" pin="K"/><wire x1="337.82" y1="-129.54" x2="342.9" y2="-129.54" width="0.1524" layer="91"/><label x="342.9" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="D8" gate="G$1" pin="A"/><wire x1="17.78" y1="-149.86" x2="12.7" y2="-149.86" width="0.1524" layer="91"/><label x="12.7" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P6" class="0">
<segment><pinref part="Q7" gate="G$1" pin="E"/><wire x1="337.82" y1="-7.62" x2="342.9" y2="-7.62" width="0.1524" layer="91"/><label x="342.9" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="R7" gate="G$1" pin="2"/><wire x1="83.82" y1="-68.58" x2="88.9" y2="-68.58" width="0.1524" layer="91"/><label x="88.9" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I6"/><wire x1="17.78" y1="-248.92" x2="12.7" y2="-248.92" width="0.1524" layer="91"/><label x="12.7" y="-248.92" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P7" class="0">
<segment><pinref part="Q8" gate="G$1" pin="E"/><wire x1="33.02" y1="-27.94" x2="38.1" y2="-27.94" width="0.1524" layer="91"/><label x="38.1" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R8" gate="G$1" pin="2"/><wire x1="134.62" y1="-68.58" x2="139.7" y2="-68.58" width="0.1524" layer="91"/><label x="139.7" y="-68.58" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I7"/><wire x1="17.78" y1="-251.46" x2="12.7" y2="-251.46" width="0.1524" layer="91"/><label x="12.7" y="-251.46" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L4A" class="0">
<segment><pinref part="D9" gate="G$1" pin="A"/><wire x1="68.58" y1="-149.86" x2="63.5" y2="-149.86" width="0.1524" layer="91"/><label x="63.5" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R21" gate="G$1" pin="1"/><wire x1="322.58" y1="-170.18" x2="317.5" y2="-170.18" width="0.1524" layer="91"/><label x="317.5" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L4M" class="0">
<segment><pinref part="D9" gate="G$1" pin="K"/><wire x1="83.82" y1="-149.86" x2="88.9" y2="-149.86" width="0.1524" layer="91"/><label x="88.9" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D10" gate="G$1" pin="A"/><wire x1="119.38" y1="-149.86" x2="114.3" y2="-149.86" width="0.1524" layer="91"/><label x="114.3" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P8" class="0">
<segment><pinref part="Q9" gate="G$1" pin="E"/><wire x1="83.82" y1="-27.94" x2="88.9" y2="-27.94" width="0.1524" layer="91"/><label x="88.9" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R9" gate="G$1" pin="1"/><wire x1="170.18" y1="-68.58" x2="165.1" y2="-68.58" width="0.1524" layer="91"/><label x="165.1" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I8"/><wire x1="17.78" y1="-254" x2="12.7" y2="-254" width="0.1524" layer="91"/><label x="12.7" y="-254" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P9" class="0">
<segment><pinref part="Q10" gate="G$1" pin="E"/><wire x1="134.62" y1="-27.94" x2="139.7" y2="-27.94" width="0.1524" layer="91"/><label x="139.7" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R10" gate="G$1" pin="1"/><wire x1="220.98" y1="-68.58" x2="215.9" y2="-68.58" width="0.1524" layer="91"/><label x="215.9" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I9"/><wire x1="17.78" y1="-256.54" x2="12.7" y2="-256.54" width="0.1524" layer="91"/><label x="12.7" y="-256.54" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L5A" class="0">
<segment><pinref part="D11" gate="G$1" pin="A"/><wire x1="170.18" y1="-149.86" x2="165.1" y2="-149.86" width="0.1524" layer="91"/><label x="165.1" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R22" gate="G$1" pin="1"/><wire x1="17.78" y1="-190.5" x2="12.7" y2="-190.5" width="0.1524" layer="91"/><label x="12.7" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L5M" class="0">
<segment><pinref part="D11" gate="G$1" pin="K"/><wire x1="185.42" y1="-149.86" x2="190.5" y2="-149.86" width="0.1524" layer="91"/><label x="190.5" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D12" gate="G$1" pin="A"/><wire x1="220.98" y1="-149.86" x2="215.9" y2="-149.86" width="0.1524" layer="91"/><label x="215.9" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P10" class="0">
<segment><pinref part="Q11" gate="G$1" pin="E"/><wire x1="185.42" y1="-27.94" x2="190.5" y2="-27.94" width="0.1524" layer="91"/><label x="190.5" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R11" gate="G$1" pin="1"/><wire x1="271.78" y1="-68.58" x2="266.7" y2="-68.58" width="0.1524" layer="91"/><label x="266.7" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I10"/><wire x1="17.78" y1="-259.08" x2="12.7" y2="-259.08" width="0.1524" layer="91"/><label x="12.7" y="-259.08" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P11" class="0">
<segment><pinref part="Q12" gate="G$1" pin="E"/><wire x1="236.22" y1="-27.94" x2="241.3" y2="-27.94" width="0.1524" layer="91"/><label x="241.3" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R12" gate="G$1" pin="1"/><wire x1="322.58" y1="-68.58" x2="317.5" y2="-68.58" width="0.1524" layer="91"/><label x="317.5" y="-68.58" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I11"/><wire x1="17.78" y1="-261.62" x2="12.7" y2="-261.62" width="0.1524" layer="91"/><label x="12.7" y="-261.62" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L6A" class="0">
<segment><pinref part="D13" gate="G$1" pin="A"/><wire x1="271.78" y1="-149.86" x2="266.7" y2="-149.86" width="0.1524" layer="91"/><label x="266.7" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R23" gate="G$1" pin="2"/><wire x1="83.82" y1="-190.5" x2="88.9" y2="-190.5" width="0.1524" layer="91"/><label x="88.9" y="-190.5" size="1.27" layer="95"/></segment>
</net>
<net name="L6M" class="0">
<segment><pinref part="D13" gate="G$1" pin="K"/><wire x1="287.02" y1="-149.86" x2="292.1" y2="-149.86" width="0.1524" layer="91"/><label x="292.1" y="-149.86" size="1.27" layer="95"/></segment>
<segment><pinref part="D14" gate="G$1" pin="A"/><wire x1="322.58" y1="-149.86" x2="317.5" y2="-149.86" width="0.1524" layer="91"/><label x="317.5" y="-149.86" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P12" class="0">
<segment><pinref part="Q13" gate="G$1" pin="E"/><wire x1="287.02" y1="-27.94" x2="292.1" y2="-27.94" width="0.1524" layer="91"/><label x="292.1" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R13" gate="G$1" pin="2"/><wire x1="33.02" y1="-88.9" x2="38.1" y2="-88.9" width="0.1524" layer="91"/><label x="38.1" y="-88.9" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I12"/><wire x1="17.78" y1="-264.16" x2="12.7" y2="-264.16" width="0.1524" layer="91"/><label x="12.7" y="-264.16" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P13" class="0">
<segment><pinref part="Q14" gate="G$1" pin="E"/><wire x1="337.82" y1="-27.94" x2="342.9" y2="-27.94" width="0.1524" layer="91"/><label x="342.9" y="-27.94" size="1.27" layer="95"/></segment>
<segment><pinref part="R14" gate="G$1" pin="2"/><wire x1="83.82" y1="-88.9" x2="88.9" y2="-88.9" width="0.1524" layer="91"/><label x="88.9" y="-88.9" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I13"/><wire x1="17.78" y1="-266.7" x2="12.7" y2="-266.7" width="0.1524" layer="91"/><label x="12.7" y="-266.7" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="L7A" class="0">
<segment><pinref part="D15" gate="G$1" pin="A"/><wire x1="17.78" y1="-170.18" x2="12.7" y2="-170.18" width="0.1524" layer="91"/><label x="12.7" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R24" gate="G$1" pin="2"/><wire x1="134.62" y1="-190.5" x2="139.7" y2="-190.5" width="0.1524" layer="91"/><label x="139.7" y="-190.5" size="1.27" layer="95"/></segment>
</net>
<net name="L7M" class="0">
<segment><pinref part="D15" gate="G$1" pin="K"/><wire x1="33.02" y1="-170.18" x2="38.1" y2="-170.18" width="0.1524" layer="91"/><label x="38.1" y="-170.18" size="1.27" layer="95"/></segment>
<segment><pinref part="D16" gate="G$1" pin="A"/><wire x1="68.58" y1="-170.18" x2="63.5" y2="-170.18" width="0.1524" layer="91"/><label x="63.5" y="-170.18" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P14" class="0">
<segment><pinref part="Q15" gate="G$1" pin="E"/><wire x1="33.02" y1="-48.26" x2="38.1" y2="-48.26" width="0.1524" layer="91"/><label x="38.1" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R15" gate="G$1" pin="2"/><wire x1="134.62" y1="-88.9" x2="139.7" y2="-88.9" width="0.1524" layer="91"/><label x="139.7" y="-88.9" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I14"/><wire x1="17.78" y1="-269.24" x2="12.7" y2="-269.24" width="0.1524" layer="91"/><label x="12.7" y="-269.24" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="P15" class="0">
<segment><pinref part="Q16" gate="G$1" pin="E"/><wire x1="83.82" y1="-48.26" x2="88.9" y2="-48.26" width="0.1524" layer="91"/><label x="88.9" y="-48.26" size="1.27" layer="95"/></segment>
<segment><pinref part="R16" gate="G$1" pin="2"/><wire x1="185.42" y1="-88.9" x2="190.5" y2="-88.9" width="0.1524" layer="91"/><label x="190.5" y="-88.9" size="1.27" layer="95"/></segment>
<segment><pinref part="U1" gate="G$1" pin="I15"/><wire x1="17.78" y1="-271.78" x2="12.7" y2="-271.78" width="0.1524" layer="91"/><label x="12.7" y="-271.78" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SIG" class="0">
<segment><pinref part="U1" gate="G$1" pin="COM"/><wire x1="48.26" y1="-233.68" x2="53.34" y2="-233.68" width="0.1524" layer="91"/><label x="53.34" y="-233.68" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="4"/><wire x1="134.62" y1="-241.3" x2="129.54" y2="-241.3" width="0.1524" layer="91"/><label x="129.54" y="-241.3" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="S0" class="0">
<segment><pinref part="U1" gate="G$1" pin="S0"/><wire x1="48.26" y1="-236.22" x2="53.34" y2="-236.22" width="0.1524" layer="91"/><label x="53.34" y="-236.22" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="7"/><wire x1="165.1" y1="-236.22" x2="170.18" y2="-236.22" width="0.1524" layer="91"/><label x="170.18" y="-236.22" size="1.27" layer="95"/></segment>
</net>
<net name="S1" class="0">
<segment><pinref part="U1" gate="G$1" pin="S1"/><wire x1="48.26" y1="-238.76" x2="53.34" y2="-238.76" width="0.1524" layer="91"/><label x="53.34" y="-238.76" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="8"/><wire x1="165.1" y1="-238.76" x2="170.18" y2="-238.76" width="0.1524" layer="91"/><label x="170.18" y="-238.76" size="1.27" layer="95"/></segment>
</net>
<net name="S2" class="0">
<segment><pinref part="U1" gate="G$1" pin="S2"/><wire x1="48.26" y1="-241.3" x2="53.34" y2="-241.3" width="0.1524" layer="91"/><label x="53.34" y="-241.3" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="9"/><wire x1="165.1" y1="-241.3" x2="170.18" y2="-241.3" width="0.1524" layer="91"/><label x="170.18" y="-241.3" size="1.27" layer="95"/></segment>
</net>
<net name="S3" class="0">
<segment><pinref part="U1" gate="G$1" pin="S3"/><wire x1="48.26" y1="-243.84" x2="53.34" y2="-243.84" width="0.1524" layer="91"/><label x="53.34" y="-243.84" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="10"/><wire x1="165.1" y1="-243.84" x2="170.18" y2="-243.84" width="0.1524" layer="91"/><label x="170.18" y="-243.84" size="1.27" layer="95"/></segment>
</net>
<net name="LED_G" class="0">
<segment><pinref part="Q17" gate="G$1" pin="G"/><wire x1="170.18" y1="-190.5" x2="165.1" y2="-190.5" width="0.1524" layer="91"/><label x="165.1" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R25" gate="G$1" pin="1"/><wire x1="220.98" y1="-190.5" x2="215.9" y2="-190.5" width="0.1524" layer="91"/><label x="215.9" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R26" gate="G$1" pin="1"/><wire x1="271.78" y1="-190.5" x2="266.7" y2="-190.5" width="0.1524" layer="91"/><label x="266.7" y="-190.5" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="LED_EIN" class="0">
<segment><pinref part="R25" gate="G$1" pin="2"/><wire x1="236.22" y1="-190.5" x2="241.3" y2="-190.5" width="0.1524" layer="91"/><label x="241.3" y="-190.5" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="2"/><wire x1="134.62" y1="-236.22" x2="129.54" y2="-236.22" width="0.1524" layer="91"/><label x="129.54" y="-236.22" size="1.27" layer="95" rot="R180"/></segment>
</net>
</nets>
</sheet></sheets>
</schematic>
</drawing>
</eagle>

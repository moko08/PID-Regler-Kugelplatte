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
<package name="SSOP24">
<description>SSOP24</description>
<smd name="1" x="-3.575" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="13" x="3.575" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="2" x="-2.925" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="14" x="2.925" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="3" x="-2.275" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="15" x="2.275" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="4" x="-1.625" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="16" x="1.625" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="5" x="-0.975" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="17" x="0.975" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="6" x="-0.325" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="18" x="0.325" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="7" x="0.325" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="19" x="-0.325" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="8" x="0.975" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="20" x="-0.975" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="9" x="1.625" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="21" x="-1.625" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="10" x="2.275" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="22" x="-2.275" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="11" x="2.925" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="23" x="-2.925" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="12" x="3.575" y="-3.65" dx="0.4" dy="2.1" layer="1"/>
<smd name="24" x="-3.575" y="3.65" dx="0.4" dy="2.1" layer="1"/>
<wire x1="-4.25" y1="-2.2" x2="4.25" y2="-2.2" width="0.1" layer="51"/>
<wire x1="4.25" y1="-2.2" x2="4.25" y2="2.2" width="0.1" layer="51"/>
<wire x1="4.25" y1="2.2" x2="-4.25" y2="2.2" width="0.1" layer="51"/>
<wire x1="-4.25" y1="2.2" x2="-4.25" y2="-2.2" width="0.1" layer="51"/>
<circle x="-3.575" y="-2.3" radius="0.1" width="0.15" layer="21"/>
<text x="-4.25" y="2.6" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-4.25" y="-3.2" size="0.6" layer="27">&gt;VALUE</text>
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
<package name="ELKO_D8_RM2.5">
<description>ELKO_D8_RM2.5</description>
<pad name="1" x="-1.25" y="0" drill="0.8" diameter="1.7" shape="round"/>
<pad name="2" x="1.25" y="0" drill="0.8" diameter="1.7" shape="round"/>
<wire x1="-4" y1="-4" x2="4" y2="-4" width="0.1" layer="51"/>
<wire x1="4" y1="-4" x2="4" y2="4" width="0.1" layer="51"/>
<wire x1="4" y1="4" x2="-4" y2="4" width="0.1" layer="51"/>
<wire x1="-4" y1="4" x2="-4" y2="-4" width="0.1" layer="51"/>
<text x="-4" y="4.4" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-4" y="-5" size="0.6" layer="27">&gt;VALUE</text>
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
<package name="ESP32-S3-WROOM-1">
<description>ESP32-S3-WROOM-1</description>
<smd name="1" x="-9.05" y="5.26" dx="2.1" dy="0.9" layer="1"/>
<smd name="2" x="-9.05" y="3.99" dx="2.1" dy="0.9" layer="1"/>
<smd name="3" x="-9.05" y="2.72" dx="2.1" dy="0.9" layer="1"/>
<smd name="4" x="-9.05" y="1.45" dx="2.1" dy="0.9" layer="1"/>
<smd name="5" x="-9.05" y="0.18" dx="2.1" dy="0.9" layer="1"/>
<smd name="6" x="-9.05" y="-1.09" dx="2.1" dy="0.9" layer="1"/>
<smd name="7" x="-9.05" y="-2.36" dx="2.1" dy="0.9" layer="1"/>
<smd name="8" x="-9.05" y="-3.63" dx="2.1" dy="0.9" layer="1"/>
<smd name="9" x="-9.05" y="-4.9" dx="2.1" dy="0.9" layer="1"/>
<smd name="10" x="-9.05" y="-6.17" dx="2.1" dy="0.9" layer="1"/>
<smd name="11" x="-9.05" y="-7.44" dx="2.1" dy="0.9" layer="1"/>
<smd name="12" x="-9.05" y="-8.71" dx="2.1" dy="0.9" layer="1"/>
<smd name="13" x="-9.05" y="-9.98" dx="2.1" dy="0.9" layer="1"/>
<smd name="14" x="-9.05" y="-11.25" dx="2.1" dy="0.9" layer="1"/>
<smd name="15" x="-6.985" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="16" x="-5.715" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="17" x="-4.445" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="18" x="-3.175" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="19" x="-1.905" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="20" x="-0.635" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="21" x="0.635" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="22" x="1.905" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="23" x="3.175" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="24" x="4.445" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="25" x="5.715" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="26" x="6.985" y="-12.8" dx="0.9" dy="2.1" layer="1"/>
<smd name="27" x="9.05" y="-11.25" dx="2.1" dy="0.9" layer="1"/>
<smd name="28" x="9.05" y="-9.98" dx="2.1" dy="0.9" layer="1"/>
<smd name="29" x="9.05" y="-8.71" dx="2.1" dy="0.9" layer="1"/>
<smd name="30" x="9.05" y="-7.44" dx="2.1" dy="0.9" layer="1"/>
<smd name="31" x="9.05" y="-6.17" dx="2.1" dy="0.9" layer="1"/>
<smd name="32" x="9.05" y="-4.9" dx="2.1" dy="0.9" layer="1"/>
<smd name="33" x="9.05" y="-3.63" dx="2.1" dy="0.9" layer="1"/>
<smd name="34" x="9.05" y="-2.36" dx="2.1" dy="0.9" layer="1"/>
<smd name="35" x="9.05" y="-1.09" dx="2.1" dy="0.9" layer="1"/>
<smd name="36" x="9.05" y="0.18" dx="2.1" dy="0.9" layer="1"/>
<smd name="37" x="9.05" y="1.45" dx="2.1" dy="0.9" layer="1"/>
<smd name="38" x="9.05" y="2.72" dx="2.1" dy="0.9" layer="1"/>
<smd name="39" x="9.05" y="3.99" dx="2.1" dy="0.9" layer="1"/>
<smd name="40" x="9.05" y="5.26" dx="2.1" dy="0.9" layer="1"/>
<smd name="41_1" x="-2.9" y="-1.06" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_2" x="-1.5" y="-1.06" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_3" x="-0.1" y="-1.06" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_4" x="-2.9" y="-2.46" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_5" x="-1.5" y="-2.46" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_6" x="-0.1" y="-2.46" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_7" x="-2.9" y="-3.86" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_8" x="-1.5" y="-3.86" dx="1.1" dy="1.1" layer="1"/>
<smd name="41_9" x="-0.1" y="-3.86" dx="1.1" dy="1.1" layer="1"/>
<wire x1="-9" y1="-12.75" x2="9" y2="-12.75" width="0.1" layer="51"/>
<wire x1="9" y1="-12.75" x2="9" y2="12.75" width="0.1" layer="51"/>
<wire x1="9" y1="12.75" x2="-9" y2="12.75" width="0.1" layer="51"/>
<wire x1="-9" y1="12.75" x2="-9" y2="-12.75" width="0.1" layer="51"/>
<circle x="-10.4" y="5.26" radius="0.1" width="0.15" layer="21"/>
<text x="-9" y="13.15" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-9" y="-13.75" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="SOT25">
<description>SOT25</description>
<smd name="1" x="-1.3" y="0.95" dx="1.6" dy="0.6" layer="1"/>
<smd name="2" x="-1.3" y="0" dx="1.6" dy="0.6" layer="1"/>
<smd name="3" x="-1.3" y="-0.95" dx="1.6" dy="0.6" layer="1"/>
<smd name="4" x="1.3" y="-0.95" dx="1.6" dy="0.6" layer="1"/>
<smd name="5" x="1.3" y="0.95" dx="1.6" dy="0.6" layer="1"/>
<wire x1="-0.8" y1="-1.45" x2="0.8" y2="-1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="-1.45" x2="0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="0.8" y1="1.45" x2="-0.8" y2="1.45" width="0.1" layer="51"/>
<wire x1="-0.8" y1="1.45" x2="-0.8" y2="-1.45" width="0.1" layer="51"/>
<circle x="-2.4" y="0.95" radius="0.1" width="0.15" layer="21"/>
<text x="-0.8" y="1.85" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-0.8" y="-2.45" size="0.6" layer="27">&gt;VALUE</text>
</package>
<package name="TASTER_6X6">
<description>TASTER_6X6</description>
<pad name="1" x="-3.25" y="2.25" drill="1" diameter="1.8" shape="round"/>
<pad name="1B" x="3.25" y="2.25" drill="1" diameter="1.8" shape="round"/>
<pad name="2" x="-3.25" y="-2.25" drill="1" diameter="1.8" shape="round"/>
<pad name="2B" x="3.25" y="-2.25" drill="1" diameter="1.8" shape="round"/>
<wire x1="-3" y1="-3" x2="3" y2="-3" width="0.1" layer="51"/>
<wire x1="3" y1="-3" x2="3" y2="3" width="0.1" layer="51"/>
<wire x1="3" y1="3" x2="-3" y2="3" width="0.1" layer="51"/>
<wire x1="-3" y1="3" x2="-3" y2="-3" width="0.1" layer="51"/>
<text x="-3" y="3.4" size="0.8" layer="25" ratio="15">&gt;NAME</text>
<text x="-3" y="-4" size="0.6" layer="27">&gt;VALUE</text>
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
<symbol name="SI2302DDS">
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
<symbol name="ESP32-S3-WROOM-1">
<wire x1="-12.7" y1="-25.4" x2="12.7" y2="-25.4" width="0.254" layer="94"/>
<wire x1="12.7" y1="-25.4" x2="12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="12.7" y1="27.94" x2="-12.7" y2="27.94" width="0.254" layer="94"/>
<wire x1="-12.7" y1="27.94" x2="-12.7" y2="-25.4" width="0.254" layer="94"/>
<pin name="3V3" x="-15.24" y="25.4" length="short" direction="pas" visible="pin"/>
<pin name="EN" x="-15.24" y="22.86" length="short" direction="pas" visible="pin"/>
<pin name="IO0" x="-15.24" y="20.32" length="short" direction="pas" visible="pin"/>
<pin name="IO1" x="-15.24" y="17.78" length="short" direction="pas" visible="pin"/>
<pin name="IO2" x="-15.24" y="15.24" length="short" direction="pas" visible="pin"/>
<pin name="IO3" x="-15.24" y="12.7" length="short" direction="pas" visible="pin"/>
<pin name="IO4" x="-15.24" y="10.16" length="short" direction="pas" visible="pin"/>
<pin name="IO5" x="-15.24" y="7.62" length="short" direction="pas" visible="pin"/>
<pin name="IO6" x="-15.24" y="5.08" length="short" direction="pas" visible="pin"/>
<pin name="IO7" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="IO8" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="IO9" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<pin name="IO10" x="-15.24" y="-5.08" length="short" direction="pas" visible="pin"/>
<pin name="IO11" x="-15.24" y="-7.62" length="short" direction="pas" visible="pin"/>
<pin name="IO12" x="-15.24" y="-10.16" length="short" direction="pas" visible="pin"/>
<pin name="IO13" x="-15.24" y="-12.7" length="short" direction="pas" visible="pin"/>
<pin name="IO14" x="-15.24" y="-15.24" length="short" direction="pas" visible="pin"/>
<pin name="IO15" x="-15.24" y="-17.78" length="short" direction="pas" visible="pin"/>
<pin name="IO16" x="-15.24" y="-20.32" length="short" direction="pas" visible="pin"/>
<pin name="IO17" x="-15.24" y="-22.86" length="short" direction="pas" visible="pin"/>
<pin name="TXD0" x="15.24" y="25.4" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="RXD0" x="15.24" y="22.86" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO18" x="15.24" y="20.32" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO19/D-" x="15.24" y="17.78" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO20/D+" x="15.24" y="15.24" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO21" x="15.24" y="12.7" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO35" x="15.24" y="10.16" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO36" x="15.24" y="7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO37" x="15.24" y="5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO38" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO39" x="15.24" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO40" x="15.24" y="-2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO41" x="15.24" y="-5.08" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO42" x="15.24" y="-7.62" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO45" x="15.24" y="-10.16" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO46" x="15.24" y="-12.7" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO47" x="15.24" y="-15.24" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="IO48" x="15.24" y="-17.78" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="GND" x="15.24" y="-20.32" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="28.54" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-27.3" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="AP2112K">
<wire x1="-12.7" y1="-5.08" x2="12.7" y2="-5.08" width="0.254" layer="94"/>
<wire x1="12.7" y1="-5.08" x2="12.7" y2="5.08" width="0.254" layer="94"/>
<wire x1="12.7" y1="5.08" x2="-12.7" y2="5.08" width="0.254" layer="94"/>
<wire x1="-12.7" y1="5.08" x2="-12.7" y2="-5.08" width="0.254" layer="94"/>
<pin name="VIN" x="-15.24" y="2.54" length="short" direction="pas" visible="pin"/>
<pin name="EN" x="-15.24" y="0" length="short" direction="pas" visible="pin"/>
<pin name="GND" x="-15.24" y="-2.54" length="short" direction="pas" visible="pin"/>
<pin name="VOUT" x="15.24" y="2.54" length="short" direction="pas" visible="pin" rot="R180"/>
<pin name="NC" x="15.24" y="0" length="short" direction="pas" visible="pin" rot="R180"/>
<text x="-12.7" y="5.68" size="1.778" layer="95">&gt;NAME</text>
<text x="-12.7" y="-6.98" size="1.27" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="TASTER">
<wire x1="-5.08" y1="0" x2="-2" y2="0" width="0.254" layer="94"/>
<wire x1="2" y1="0" x2="5.08" y2="0" width="0.254" layer="94"/>
<wire x1="-2" y1="0" x2="1.8" y2="1.6" width="0.254" layer="94"/>
<wire x1="0" y1="0.85" x2="0" y2="2.2" width="0.254" layer="94"/>
<pin name="1" x="-7.62" y="0" length="short" direction="pas" visible="off"/>
<pin name="2" x="7.62" y="0" length="short" direction="pas" visible="off" rot="R180"/>
<text x="-5.08" y="3.14" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-4.44" size="1.27" layer="96">&gt;VALUE</text>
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
<devices><device name="" package="SSOP24">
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
<deviceset name="SI2302DDS" prefix="Q" uservalue="yes">
<gates><gate name="G$1" symbol="SI2302DDS" x="0" y="0"/></gates>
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
<devices><device name="" package="ELKO_D8_RM2.5">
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
<deviceset name="ESP32-S3-WROOM-1" prefix="U" uservalue="yes">
<gates><gate name="G$1" symbol="ESP32-S3-WROOM-1" x="0" y="0"/></gates>
<devices><device name="" package="ESP32-S3-WROOM-1">
<connects>
<connect gate="G$1" pin="3V3" pad="2"/>
<connect gate="G$1" pin="EN" pad="3"/>
<connect gate="G$1" pin="IO0" pad="27"/>
<connect gate="G$1" pin="IO1" pad="39"/>
<connect gate="G$1" pin="IO2" pad="38"/>
<connect gate="G$1" pin="IO3" pad="15"/>
<connect gate="G$1" pin="IO4" pad="4"/>
<connect gate="G$1" pin="IO5" pad="5"/>
<connect gate="G$1" pin="IO6" pad="6"/>
<connect gate="G$1" pin="IO7" pad="7"/>
<connect gate="G$1" pin="IO8" pad="12"/>
<connect gate="G$1" pin="IO9" pad="17"/>
<connect gate="G$1" pin="IO10" pad="18"/>
<connect gate="G$1" pin="IO11" pad="19"/>
<connect gate="G$1" pin="IO12" pad="20"/>
<connect gate="G$1" pin="IO13" pad="21"/>
<connect gate="G$1" pin="IO14" pad="22"/>
<connect gate="G$1" pin="IO15" pad="8"/>
<connect gate="G$1" pin="IO16" pad="9"/>
<connect gate="G$1" pin="IO17" pad="10"/>
<connect gate="G$1" pin="TXD0" pad="37"/>
<connect gate="G$1" pin="RXD0" pad="36"/>
<connect gate="G$1" pin="IO18" pad="11"/>
<connect gate="G$1" pin="IO19/D-" pad="13"/>
<connect gate="G$1" pin="IO20/D+" pad="14"/>
<connect gate="G$1" pin="IO21" pad="23"/>
<connect gate="G$1" pin="IO35" pad="28"/>
<connect gate="G$1" pin="IO36" pad="29"/>
<connect gate="G$1" pin="IO37" pad="30"/>
<connect gate="G$1" pin="IO38" pad="31"/>
<connect gate="G$1" pin="IO39" pad="32"/>
<connect gate="G$1" pin="IO40" pad="33"/>
<connect gate="G$1" pin="IO41" pad="34"/>
<connect gate="G$1" pin="IO42" pad="35"/>
<connect gate="G$1" pin="IO45" pad="26"/>
<connect gate="G$1" pin="IO46" pad="16"/>
<connect gate="G$1" pin="IO47" pad="24"/>
<connect gate="G$1" pin="IO48" pad="25"/>
<connect gate="G$1" pin="GND" pad="1 40 41_1 41_2 41_3 41_4 41_5 41_6 41_7 41_8 41_9"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="AP2112K" prefix="U" uservalue="yes">
<gates><gate name="G$1" symbol="AP2112K" x="0" y="0"/></gates>
<devices><device name="" package="SOT25">
<connects>
<connect gate="G$1" pin="VIN" pad="1"/>
<connect gate="G$1" pin="EN" pad="3"/>
<connect gate="G$1" pin="GND" pad="2"/>
<connect gate="G$1" pin="VOUT" pad="5"/>
<connect gate="G$1" pin="NC" pad="4"/>
</connects>
<technologies><technology name=""><attribute name="TME" value=""/></technology></technologies>
</device></devices>
</deviceset>
<deviceset name="TASTER" prefix="S" uservalue="yes">
<gates><gate name="G$1" symbol="TASTER" x="0" y="0"/></gates>
<devices><device name="" package="TASTER_6X6">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2B"/>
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
<part name="U1" library="Kugelplatte" deviceset="ESP32-S3-WROOM-1" device="" value="ESP32-S3-WROOM-1-N4"></part>
<part name="U2" library="Kugelplatte" deviceset="AP2112K" device="" value="AP2112K-3.3"></part>
<part name="J1" library="Kugelplatte" deviceset="WANNE10" device="" value="Wannenstecker 2x5"></part>
<part name="J2" library="Kugelplatte" deviceset="USB-C" device="" value="USB4105-GF-A"></part>
<part name="R1" library="Kugelplatte" deviceset="R" device="" value="5k1"></part>
<part name="R2" library="Kugelplatte" deviceset="R" device="" value="5k1"></part>
<part name="C1" library="Kugelplatte" deviceset="ELKO8" device="" value="470uF 10V"></part>
<part name="C2" library="Kugelplatte" deviceset="C" device="" value="100nF"></part>
<part name="C3" library="Kugelplatte" deviceset="C" device="" value="22uF"></part>
<part name="C4" library="Kugelplatte" deviceset="C" device="" value="22uF"></part>
<part name="C5" library="Kugelplatte" deviceset="C" device="" value="22uF"></part>
<part name="C6" library="Kugelplatte" deviceset="C" device="" value="100nF"></part>
<part name="R5" library="Kugelplatte" deviceset="R" device="" value="10k"></part>
<part name="C7" library="Kugelplatte" deviceset="C" device="" value="1uF"></part>
<part name="S1" library="Kugelplatte" deviceset="TASTER" device="" value="RESET"></part>
<part name="S2" library="Kugelplatte" deviceset="TASTER" device="" value="BOOT"></part>
<part name="R3" library="Kugelplatte" deviceset="R" device="" value="220"></part>
<part name="R4" library="Kugelplatte" deviceset="R" device="" value="220"></part>
<part name="J3" library="Kugelplatte" deviceset="SERVO" device="" value="Servo X"></part>
<part name="J4" library="Kugelplatte" deviceset="SERVO" device="" value="Servo Y"></part>
</parts>
<sheets><sheet>
<plain>
<text x="0" y="5.08" size="3.81" layer="97">Versorgung</text>
<text x="0" y="-71.12" size="3.81" layer="97">Controller</text>
<text x="0" y="-160.02" size="3.81" layer="97">Stecker</text>
</plain>
<instances>
<instance part="J2" gate="G$1" x="33.02" y="-15.24" smashed="yes"><attribute name="NAME" x="20.32" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-27.3" size="1.27" layer="96"/></instance>
<instance part="R1" gate="G$1" x="91.44" y="-7.62" smashed="yes"><attribute name="NAME" x="86.36" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="86.36" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="R2" gate="G$1" x="142.24" y="-7.62" smashed="yes"><attribute name="NAME" x="137.16" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="137.16" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="C1" gate="G$1" x="193.04" y="-7.62" smashed="yes"><attribute name="NAME" x="187.96" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="187.96" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="C2" gate="G$1" x="243.84" y="-7.62" smashed="yes"><attribute name="NAME" x="238.76" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="238.76" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="C3" gate="G$1" x="294.64" y="-7.62" smashed="yes"><attribute name="NAME" x="289.56" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="289.56" y="-12.06" size="1.27" layer="96"/></instance>
<instance part="U2" gate="G$1" x="353.06" y="-10.16" smashed="yes"><attribute name="NAME" x="340.36" y="-4.48" size="1.778" layer="95"/><attribute name="VALUE" x="340.36" y="-17.14" size="1.27" layer="96"/></instance>
<instance part="C4" gate="G$1" x="25.4" y="-43.18" smashed="yes"><attribute name="NAME" x="20.32" y="-40.04" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-47.62" size="1.27" layer="96"/></instance>
<instance part="U1" gate="G$1" x="33.02" y="-109.22" smashed="yes"><attribute name="NAME" x="20.32" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-136.52" size="1.27" layer="96"/></instance>
<instance part="C5" gate="G$1" x="91.44" y="-83.82" smashed="yes"><attribute name="NAME" x="86.36" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="86.36" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="C6" gate="G$1" x="142.24" y="-83.82" smashed="yes"><attribute name="NAME" x="137.16" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="137.16" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="R5" gate="G$1" x="193.04" y="-83.82" smashed="yes"><attribute name="NAME" x="187.96" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="187.96" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="C7" gate="G$1" x="243.84" y="-83.82" smashed="yes"><attribute name="NAME" x="238.76" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="238.76" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="S1" gate="G$1" x="294.64" y="-83.82" smashed="yes"><attribute name="NAME" x="289.56" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="289.56" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="S2" gate="G$1" x="345.44" y="-83.82" smashed="yes"><attribute name="NAME" x="340.36" y="-80.68" size="1.778" layer="95"/><attribute name="VALUE" x="340.36" y="-88.26" size="1.27" layer="96"/></instance>
<instance part="J1" gate="G$1" x="33.02" y="-177.8" smashed="yes"><attribute name="NAME" x="20.32" y="-169.58" size="1.778" layer="95"/><attribute name="VALUE" x="20.32" y="-187.32" size="1.27" layer="96"/></instance>
<instance part="J3" gate="G$1" x="99.06" y="-175.26" smashed="yes"><attribute name="NAME" x="86.36" y="-169.58" size="1.778" layer="95"/><attribute name="VALUE" x="86.36" y="-182.24" size="1.27" layer="96"/></instance>
<instance part="R3" gate="G$1" x="157.48" y="-172.72" smashed="yes"><attribute name="NAME" x="152.4" y="-169.58" size="1.778" layer="95"/><attribute name="VALUE" x="152.4" y="-177.16" size="1.27" layer="96"/></instance>
<instance part="J4" gate="G$1" x="215.9" y="-175.26" smashed="yes"><attribute name="NAME" x="203.2" y="-169.58" size="1.778" layer="95"/><attribute name="VALUE" x="203.2" y="-182.24" size="1.27" layer="96"/></instance>
<instance part="R4" gate="G$1" x="274.32" y="-172.72" smashed="yes"><attribute name="NAME" x="269.24" y="-169.58" size="1.778" layer="95"/><attribute name="VALUE" x="269.24" y="-177.16" size="1.27" layer="96"/></instance>
</instances>
<busses/>
<nets>
<net name="3V3" class="0">
<segment><pinref part="U1" gate="G$1" pin="3V3"/><wire x1="17.78" y1="-83.82" x2="12.7" y2="-83.82" width="0.1524" layer="91"/><label x="12.7" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U2" gate="G$1" pin="VOUT"/><wire x1="368.3" y1="-7.62" x2="373.38" y2="-7.62" width="0.1524" layer="91"/><label x="373.38" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="J1" gate="G$1" pin="6"/><wire x1="48.26" y1="-172.72" x2="53.34" y2="-172.72" width="0.1524" layer="91"/><label x="53.34" y="-172.72" size="1.27" layer="95"/></segment>
<segment><pinref part="C4" gate="G$1" pin="2"/><wire x1="33.02" y1="-43.18" x2="38.1" y2="-43.18" width="0.1524" layer="91"/><label x="38.1" y="-43.18" size="1.27" layer="95"/></segment>
<segment><pinref part="C5" gate="G$1" pin="1"/><wire x1="83.82" y1="-83.82" x2="78.74" y2="-83.82" width="0.1524" layer="91"/><label x="78.74" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C6" gate="G$1" pin="1"/><wire x1="134.62" y1="-83.82" x2="129.54" y2="-83.82" width="0.1524" layer="91"/><label x="129.54" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R5" gate="G$1" pin="1"/><wire x1="185.42" y1="-83.82" x2="180.34" y2="-83.82" width="0.1524" layer="91"/><label x="180.34" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="GND" class="0">
<segment><pinref part="U1" gate="G$1" pin="GND"/><wire x1="48.26" y1="-129.54" x2="53.34" y2="-129.54" width="0.1524" layer="91"/><label x="53.34" y="-129.54" size="1.27" layer="95"/></segment>
<segment><pinref part="U2" gate="G$1" pin="GND"/><wire x1="337.82" y1="-12.7" x2="332.74" y2="-12.7" width="0.1524" layer="91"/><label x="332.74" y="-12.7" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="3"/><wire x1="17.78" y1="-177.8" x2="12.7" y2="-177.8" width="0.1524" layer="91"/><label x="12.7" y="-177.8" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="5"/><wire x1="17.78" y1="-182.88" x2="12.7" y2="-182.88" width="0.1524" layer="91"/><label x="12.7" y="-182.88" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J2" gate="G$1" pin="GND"/><wire x1="17.78" y1="-7.62" x2="12.7" y2="-7.62" width="0.1524" layer="91"/><label x="12.7" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J2" gate="G$1" pin="SHIELD"/><wire x1="17.78" y1="-10.16" x2="12.7" y2="-10.16" width="0.1524" layer="91"/><label x="12.7" y="-10.16" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R1" gate="G$1" pin="1"/><wire x1="83.82" y1="-7.62" x2="78.74" y2="-7.62" width="0.1524" layer="91"/><label x="78.74" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R2" gate="G$1" pin="2"/><wire x1="149.86" y1="-7.62" x2="154.94" y2="-7.62" width="0.1524" layer="91"/><label x="154.94" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="C1" gate="G$1" pin="-"/><wire x1="200.66" y1="-7.62" x2="205.74" y2="-7.62" width="0.1524" layer="91"/><label x="205.74" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="C2" gate="G$1" pin="1"/><wire x1="236.22" y1="-7.62" x2="231.14" y2="-7.62" width="0.1524" layer="91"/><label x="231.14" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C3" gate="G$1" pin="1"/><wire x1="287.02" y1="-7.62" x2="281.94" y2="-7.62" width="0.1524" layer="91"/><label x="281.94" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C4" gate="G$1" pin="1"/><wire x1="17.78" y1="-43.18" x2="12.7" y2="-43.18" width="0.1524" layer="91"/><label x="12.7" y="-43.18" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C5" gate="G$1" pin="2"/><wire x1="99.06" y1="-83.82" x2="104.14" y2="-83.82" width="0.1524" layer="91"/><label x="104.14" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="C6" gate="G$1" pin="2"/><wire x1="149.86" y1="-83.82" x2="154.94" y2="-83.82" width="0.1524" layer="91"/><label x="154.94" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="C7" gate="G$1" pin="1"/><wire x1="236.22" y1="-83.82" x2="231.14" y2="-83.82" width="0.1524" layer="91"/><label x="231.14" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="S1" gate="G$1" pin="2"/><wire x1="302.26" y1="-83.82" x2="307.34" y2="-83.82" width="0.1524" layer="91"/><label x="307.34" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="S2" gate="G$1" pin="2"/><wire x1="353.06" y1="-83.82" x2="358.14" y2="-83.82" width="0.1524" layer="91"/><label x="358.14" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="J3" gate="G$1" pin="GND"/><wire x1="83.82" y1="-172.72" x2="78.74" y2="-172.72" width="0.1524" layer="91"/><label x="78.74" y="-172.72" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J4" gate="G$1" pin="GND"/><wire x1="200.66" y1="-172.72" x2="195.58" y2="-172.72" width="0.1524" layer="91"/><label x="195.58" y="-172.72" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="EN" class="0">
<segment><pinref part="U1" gate="G$1" pin="EN"/><wire x1="17.78" y1="-86.36" x2="12.7" y2="-86.36" width="0.1524" layer="91"/><label x="12.7" y="-86.36" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R5" gate="G$1" pin="2"/><wire x1="200.66" y1="-83.82" x2="205.74" y2="-83.82" width="0.1524" layer="91"/><label x="205.74" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="C7" gate="G$1" pin="2"/><wire x1="251.46" y1="-83.82" x2="256.54" y2="-83.82" width="0.1524" layer="91"/><label x="256.54" y="-83.82" size="1.27" layer="95"/></segment>
<segment><pinref part="S1" gate="G$1" pin="1"/><wire x1="287.02" y1="-83.82" x2="281.94" y2="-83.82" width="0.1524" layer="91"/><label x="281.94" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="BOOT" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO0"/><wire x1="17.78" y1="-88.9" x2="12.7" y2="-88.9" width="0.1524" layer="91"/><label x="12.7" y="-88.9" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="S2" gate="G$1" pin="1"/><wire x1="337.82" y1="-83.82" x2="332.74" y2="-83.82" width="0.1524" layer="91"/><label x="332.74" y="-83.82" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SIG" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO8"/><wire x1="17.78" y1="-109.22" x2="12.7" y2="-109.22" width="0.1524" layer="91"/><label x="12.7" y="-109.22" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="4"/><wire x1="17.78" y1="-180.34" x2="12.7" y2="-180.34" width="0.1524" layer="91"/><label x="12.7" y="-180.34" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="S0" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO4"/><wire x1="17.78" y1="-99.06" x2="12.7" y2="-99.06" width="0.1524" layer="91"/><label x="12.7" y="-99.06" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="7"/><wire x1="48.26" y1="-175.26" x2="53.34" y2="-175.26" width="0.1524" layer="91"/><label x="53.34" y="-175.26" size="1.27" layer="95"/></segment>
</net>
<net name="S1" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO5"/><wire x1="17.78" y1="-101.6" x2="12.7" y2="-101.6" width="0.1524" layer="91"/><label x="12.7" y="-101.6" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="8"/><wire x1="48.26" y1="-177.8" x2="53.34" y2="-177.8" width="0.1524" layer="91"/><label x="53.34" y="-177.8" size="1.27" layer="95"/></segment>
</net>
<net name="S2" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO6"/><wire x1="17.78" y1="-104.14" x2="12.7" y2="-104.14" width="0.1524" layer="91"/><label x="12.7" y="-104.14" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="9"/><wire x1="48.26" y1="-180.34" x2="53.34" y2="-180.34" width="0.1524" layer="91"/><label x="53.34" y="-180.34" size="1.27" layer="95"/></segment>
</net>
<net name="S3" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO7"/><wire x1="17.78" y1="-106.68" x2="12.7" y2="-106.68" width="0.1524" layer="91"/><label x="12.7" y="-106.68" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="10"/><wire x1="48.26" y1="-182.88" x2="53.34" y2="-182.88" width="0.1524" layer="91"/><label x="53.34" y="-182.88" size="1.27" layer="95"/></segment>
</net>
<net name="LED_EIN" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO10"/><wire x1="17.78" y1="-114.3" x2="12.7" y2="-114.3" width="0.1524" layer="91"/><label x="12.7" y="-114.3" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="2"/><wire x1="17.78" y1="-175.26" x2="12.7" y2="-175.26" width="0.1524" layer="91"/><label x="12.7" y="-175.26" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SERVO_X" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO11"/><wire x1="17.78" y1="-116.84" x2="12.7" y2="-116.84" width="0.1524" layer="91"/><label x="12.7" y="-116.84" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R3" gate="G$1" pin="1"/><wire x1="149.86" y1="-172.72" x2="144.78" y2="-172.72" width="0.1524" layer="91"/><label x="144.78" y="-172.72" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SERVO_Y" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO12"/><wire x1="17.78" y1="-119.38" x2="12.7" y2="-119.38" width="0.1524" layer="91"/><label x="12.7" y="-119.38" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="R4" gate="G$1" pin="1"/><wire x1="266.7" y1="-172.72" x2="261.62" y2="-172.72" width="0.1524" layer="91"/><label x="261.62" y="-172.72" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="USB_DP" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO20/D+"/><wire x1="48.26" y1="-93.98" x2="53.34" y2="-93.98" width="0.1524" layer="91"/><label x="53.34" y="-93.98" size="1.27" layer="95"/></segment>
<segment><pinref part="J2" gate="G$1" pin="D+"/><wire x1="48.26" y1="-15.24" x2="53.34" y2="-15.24" width="0.1524" layer="91"/><label x="53.34" y="-15.24" size="1.27" layer="95"/></segment>
</net>
<net name="USB_DM" class="0">
<segment><pinref part="U1" gate="G$1" pin="IO19/D-"/><wire x1="48.26" y1="-91.44" x2="53.34" y2="-91.44" width="0.1524" layer="91"/><label x="53.34" y="-91.44" size="1.27" layer="95"/></segment>
<segment><pinref part="J2" gate="G$1" pin="D-"/><wire x1="48.26" y1="-17.78" x2="53.34" y2="-17.78" width="0.1524" layer="91"/><label x="53.34" y="-17.78" size="1.27" layer="95"/></segment>
</net>
<net name="5V" class="0">
<segment><pinref part="U2" gate="G$1" pin="VIN"/><wire x1="337.82" y1="-7.62" x2="332.74" y2="-7.62" width="0.1524" layer="91"/><label x="332.74" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="U2" gate="G$1" pin="EN"/><wire x1="337.82" y1="-10.16" x2="332.74" y2="-10.16" width="0.1524" layer="91"/><label x="332.74" y="-10.16" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J1" gate="G$1" pin="1"/><wire x1="17.78" y1="-172.72" x2="12.7" y2="-172.72" width="0.1524" layer="91"/><label x="12.7" y="-172.72" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J2" gate="G$1" pin="VBUS"/><wire x1="48.26" y1="-7.62" x2="53.34" y2="-7.62" width="0.1524" layer="91"/><label x="53.34" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="C1" gate="G$1" pin="+"/><wire x1="185.42" y1="-7.62" x2="180.34" y2="-7.62" width="0.1524" layer="91"/><label x="180.34" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="C2" gate="G$1" pin="2"/><wire x1="251.46" y1="-7.62" x2="256.54" y2="-7.62" width="0.1524" layer="91"/><label x="256.54" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="C3" gate="G$1" pin="2"/><wire x1="302.26" y1="-7.62" x2="307.34" y2="-7.62" width="0.1524" layer="91"/><label x="307.34" y="-7.62" size="1.27" layer="95"/></segment>
<segment><pinref part="J3" gate="G$1" pin="5V"/><wire x1="83.82" y1="-175.26" x2="78.74" y2="-175.26" width="0.1524" layer="91"/><label x="78.74" y="-175.26" size="1.27" layer="95" rot="R180"/></segment>
<segment><pinref part="J4" gate="G$1" pin="5V"/><wire x1="200.66" y1="-175.26" x2="195.58" y2="-175.26" width="0.1524" layer="91"/><label x="195.58" y="-175.26" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="CC1" class="0">
<segment><pinref part="J2" gate="G$1" pin="CC1"/><wire x1="48.26" y1="-10.16" x2="53.34" y2="-10.16" width="0.1524" layer="91"/><label x="53.34" y="-10.16" size="1.27" layer="95"/></segment>
<segment><pinref part="R1" gate="G$1" pin="2"/><wire x1="99.06" y1="-7.62" x2="104.14" y2="-7.62" width="0.1524" layer="91"/><label x="104.14" y="-7.62" size="1.27" layer="95"/></segment>
</net>
<net name="CC2" class="0">
<segment><pinref part="J2" gate="G$1" pin="CC2"/><wire x1="48.26" y1="-12.7" x2="53.34" y2="-12.7" width="0.1524" layer="91"/><label x="53.34" y="-12.7" size="1.27" layer="95"/></segment>
<segment><pinref part="R2" gate="G$1" pin="1"/><wire x1="134.62" y1="-7.62" x2="129.54" y2="-7.62" width="0.1524" layer="91"/><label x="129.54" y="-7.62" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SX" class="0">
<segment><pinref part="R3" gate="G$1" pin="2"/><wire x1="165.1" y1="-172.72" x2="170.18" y2="-172.72" width="0.1524" layer="91"/><label x="170.18" y="-172.72" size="1.27" layer="95"/></segment>
<segment><pinref part="J3" gate="G$1" pin="SIG"/><wire x1="83.82" y1="-177.8" x2="78.74" y2="-177.8" width="0.1524" layer="91"/><label x="78.74" y="-177.8" size="1.27" layer="95" rot="R180"/></segment>
</net>
<net name="SY" class="0">
<segment><pinref part="R4" gate="G$1" pin="2"/><wire x1="281.94" y1="-172.72" x2="287.02" y2="-172.72" width="0.1524" layer="91"/><label x="287.02" y="-172.72" size="1.27" layer="95"/></segment>
<segment><pinref part="J4" gate="G$1" pin="SIG"/><wire x1="200.66" y1="-177.8" x2="195.58" y2="-177.8" width="0.1524" layer="91"/><label x="195.58" y="-177.8" size="1.27" layer="95" rot="R180"/></segment>
</net>
</nets>
</sheet></sheets>
</schematic>
</drawing>
</eagle>

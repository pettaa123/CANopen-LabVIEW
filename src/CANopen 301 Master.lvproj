<?xml version='1.0' encoding='UTF-8'?>
<Project Type="Project" LVVersion="20008000">
	<Property Name="NI.LV.All.SaveVersion" Type="Str">20.0</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Property Name="NI.Project.Description" Type="Str"></Property>
	<Item Name="My Computer" Type="My Computer">
		<Property Name="NI.SortType" Type="Int">3</Property>
		<Property Name="server.app.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.control.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.tcp.enabled" Type="Bool">false</Property>
		<Property Name="server.tcp.port" Type="Int">0</Property>
		<Property Name="server.tcp.serviceName" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.tcp.serviceName.default" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.vi.callsEnabled" Type="Bool">true</Property>
		<Property Name="server.vi.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="specify.custom.address" Type="Bool">false</Property>
		<Item Name="Node Record.lvclass" Type="LVClass" URL="../Node Record/Node Record.lvclass"/>
		<Item Name="Route Table.lvclass" Type="LVClass" URL="../Route Table/Route Table.lvclass"/>
		<Item Name="Test1.vi" Type="VI" URL="../../tests/Test1.vi"/>
		<Item Name="SDO Engine.lvlib" Type="Library" URL="../SDO Engine/SDO Engine.lvlib"/>
		<Item Name="CANopen Master Typedefs.lvlib" Type="Library" URL="../Typedefs/CANopen Master Typedefs.lvlib"/>
		<Item Name="CANopen 301 Master.lvclass" Type="LVClass" URL="../Master/CANopen 301 Master.lvclass"/>
		<Item Name="Dependencies" Type="Dependencies"/>
		<Item Name="Build Specifications" Type="Build"/>
	</Item>
</Project>

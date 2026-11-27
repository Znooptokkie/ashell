import QtQuick
import Quickshell

import "./widgets/network"
import "./widgets/cooling"
import "./widgets/system"

import "./panels/menu"

ShellRoot {
    Network {} 
    Cooling {}
    System {} 

    MainMenu {}
}
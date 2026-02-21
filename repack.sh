#!/bin/bash
rm -rf control
rm -f *.tar.gz
mkdir control

ar x sdk-connectivity-tool_0.4.21+0m6_armel.deb
tar xzvf control.tar.gz -C control

cp -v new_control control/control
cd control
tar czvf ../control.tar.gz .
cd ..
cp sdk-connectivity-tool_0.4.21+0m6_armel.deb sdk-connectivity-tool.deb
ar r sdk-connectivity-tool.deb control.tar.gz
cp sdk-connectivity-tool.deb ../sdk-connectivity-tool.deb
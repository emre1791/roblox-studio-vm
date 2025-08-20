FROM mcr.microsoft.com/windows:ltsc2019

# Install Nodejs
RUN powershell.exe Invoke-WebRequest -OutFile nodejs.zip -UseBasicParsing https://nodejs.org/dist/v19.1.0/node-v19.1.0-win-x64.zip
RUN powershell.exe Expand-Archive nodejs.zip -DestinationPath C:\;
RUN powershell.exe Rename-Item "C:\\node-v19.1.0-win-x64" c:\nodejs
RUN SETX PATH C:\nodejs

USER ContainerAdministrator

RUN powershell.exe Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope LocalMachine -Force

EXPOSE 8082

COPY . C:/app

RUN powershell.exe C:/app/src/studio-runner/install_studio.ps1

CMD ["powershell", "C:/app/src/main.ps1"]

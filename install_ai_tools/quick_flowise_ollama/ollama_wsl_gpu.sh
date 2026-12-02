#!/bin/bash

# Last amended: 29th August, 2026

# This is the password of your WSL ubuntu account
#  Change it, if different 
#    DO NOT PUT ANY SPACES ANYWHERE ON THIS LINE
#      NEITHER AROUND '=' NOR BEFORE 'password'
#       NOR AT EHE END
password="ashok"

#echo "185.199.111.133 raw.githubusercontent.com" | sudo tee -a /etc/hosts
echo $password | sudo -S sh -c 'echo "185.199.111.133 raw.githubusercontent.com" >> /etc/hosts'

cat /etc/hosts

# Run following script only once
if [ ! -f /home/$USER/firsttime.txt ]; then
	echo "========script=============="
	echo "Will update Ubuntu and install nodejs"
	echo "Will install cuda toolkit"
	echo "Will install docker"
	echo "Will install python venv"
	echo "Install portainer"
	echo "Will install flowise docker"
	echo "Will install ollama docker for gpu"
	echo "Will install milvus vector store"
	echo "Will install meilisearch vector store"
	echo "Will install chromadb docker"
	echo "Wil install crewai"
	echo "Will install n8n docker"
	echo "Will install dify docker"
	echo "Will install mongodb and mongosh:"
	echo "Installs postgres db and pgvector"
	echo "Installs xinference"
	echo "Installs AutoGen Studio"
	echo "Install latest anaconda"
	echo "Install Visual Studio Coder"
	echo "Will install Ragflow docker"
	echo "==========================="
	# Tests different software installation
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/quick_flowise_ollama/test_laptop_gpu.sh

	# Needed as .bashrc is not executing when terminal opens
	# Amend .profile

	echo '# if running bash'   >> /home/$USER/.profile
	echo 'if [ -n "$BASH_VERSION" ]; then' >> /home/$USER/.profile
	echo '# include .bashrc if it exists'   >> /home/$USER/.profile
	echo ' if [ -f "$HOME/.bashrc" ]; then'  >> /home/$USER/.profile
	echo '      . "$HOME/.bashrc"'  >> /home/$USER/.profile
	echo '    fi'  >> /home/$USER/.profile
	echo 'fi'  >> /home/$USER/.profile
	echo firsttime.txt > firsttime.txt
else
	echo "  "
	echo "=====***======"
	echo "WSL ubuntu WINDOW will close many times during installation"
	echo "Each time, double click to open it, and each time "
	echo "issue the command:"
	echo "            ./ollama_wsl_gpu.sh"
	echo "   Answer Y to most questions, if asked"
	echo "      till, all software is installed."
	echo "   You may have to supply your ubuntu pasword"
	echo "================"
	echo "   "
	echo "   "
	echo "    "
	echo -en "\007"
fi

sleep 2

# Are we having wsl system
WSL=$(cat /proc/version)
WSLSYSTEM=
if echo "$WSL" | grep -qi wsl ; then
    WSLSYSTEM="yes"
fi


FILE="/home/$USER/install_progerss.txt"
LINE="Record of installation progress"
if ! grep -qF "$LINE" "$FILE"; then
    echo "   "       >> "$FILE"
	echo "=========" >> "$FILE"
    echo "$LINE" >> "$FILE"
	echo "=========" >> "$FILE"
	echo "   "       >> "$FILE"
fi

# What all is installed
cat /home/$USER/install_progerss.txt
sleep 2

################
# Update Ubuntu
################

cd /home/$USER
if [ ! -f /home/$USER/ubuntu_updated.txt ]; then
    mkdir /home/$USER/Documents/llms
	cd /home/$USER/Documents/llms
    wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/misc/Types_of_LLMs_and_Agents.pdf
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/misc/Technical%20concepts.pdf
	cd /home/$USER
    echo "  "
    echo "------------"                            
    echo " Will update Ubuntu"                     
    echo " You will be asked for password...supply it..."
    echo "----------"                              
    echo " "
    sleep 2
    echo $password | sudo -S apt update
    sudo apt upgrade -y
    # To get multiple python versions, install repo
    # See: https://askubuntu.com/a/1538589
    sudo add-apt-repository ppa:deadsnakes/ppa -y
    sudo apt update 
    # pipx to install poetry
    sudo apt install zip unzip net-tools cmake  build-essential python3-pip tilde curl git  python3-dev python3-venv gcc g++ make jq  openssh-server libfuse2 pipx -y  
    sudo apt -y install python3-pip python3-dev python3-venv gcc g++ make jq 
    sudo apt-get install python3-tk -y
    sudo apt-get install libssl-dev libcurl4-openssl-dev -y
	# Install Markdown reader
	echo "Installing marktext markdown reader"
	sudo snap install marktext
    echo "Ubuntu is updated" > /home/$USER/ubuntu_updated.txt   # To avoid repeat updation
    # Download docker installation scripts
    wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/ubuntu_docker1.sh -P /home/$USER
    wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/ubuntu_docker2.sh -P /home/$USER
    perl -pi -e 's/\r\n/\n/g' /home/$USER/ubuntu_docker1.sh
    perl -pi -e 's/\r\n/\n/g' /home/$USER/ubuntu_docker2.sh
    chmod +x /home/$USER/*.sh
    echo " "
    echo "Ubuntu upgraded ......"  
    echo "  "
	echo "  "
	echo "===="
	echo "Installing nodejs ver 22.x"
	echo "===="
	echo "  "
	sleep 4
	# First, update your package list
    sudo apt update
    # Install curl if you don't have it
    sudo apt install curl -y
	# Download and run the setup script for the desired Node.js version (e.g., Node.js 22.x LTS)
    # Replace '22.x' with the desired major version if needed
    #curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
	# First Install nvm
	# Refer: https://github.com/nvm-sh/nvm#installing-and-updating
	curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
	# Run this command to inject the correct paths and auto-completion scripts
	#   into your configuration file:
    echo 'export NVM_DIR="$HOME/.nvm"' >> "/home/$USER/.bashrc"
	echo '[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"' >> "/home/$USER/.bashrc"
	echo '[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"' >> "/home/$USER/.bashrc"
	# Activate nvm
	source /home/$USER/.bashrc
    # Now install Node.js and npm
	export NVM_DIR="$HOME/.nvm"
	[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
	[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
    nvm install --lts
    nvm install --lts
	nvm use --lts
	echo "NodeJS installed"
	echo " "
	sleep 3
	# Record date/time in history
	echo 'export HISTTIMEFORMAT="%F %T "'  >> /home/$USER/.bashrc
	echo $password | sudo -S  apt install npm
	echo "Install httpd server"
	sudo apt-get install apache2 -y
	cd /home/$USER
	# Install pandoc to convert .md files to .txt files
	sudo apt install pandoc  -y
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/convert_md_to_txt.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/index.html
	sudo mv /home/$USER/index.html  /var/www/html/index.html
	mkdir -p /home/$USER/Documents/apache2
	cd /home/$USER
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/indexDownload.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/mvIndex.sh
	chmod +x *.sh
	mkdir -p /home/$USER/apache2
	cd /home/$USER/apache2
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/mvIndex.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/indexDownload.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/convert_pdf_to_text.py
	chmod +x *.sh
	echo '#!/bin/bash'                                         | tee    /home/$USER/start_apache2.sh
	echo " "                                                   | tee -a /home/$USER/start_apache2.sh
	echo "cd ~/"                                               | tee -a /home/$USER/start_apache2.sh
	echo "echo 'Port is 80.'"                                  | tee -a /home/$USER/start_apache2.sh
	echo "echo 'Web server is at /var/www/html/'"              | tee -a /home/$USER/start_apache2.sh
	echo "sudo systemctl restart apache2"                      | tee -a /home/$USER/start_apache2.sh
	echo "cd /home/$USER"                                      | tee -a /home/$USER/start_apache2.sh 
	echo "echo '    '"                                         | tee -a /home/$USER/start_apache2.sh 
	echo "echo '=========='"                                   | tee -a /home/$USER/start_apache2.sh 
	echo "echo 'Two related files are: '"					   | tee -a /home/$USER/start_apache2.sh 
	echo "echo '   1. indexDownload.sh'"					   | tee -a /home/$USER/start_apache2.sh 		
	echo "echo '   2. mvIndex.sh'"				               | tee -a /home/$USER/start_apache2.sh 
	echo "echo '=========='"                                   | tee -a /home/$USER/start_apache2.sh 
	echo "echo '    '"                                         | tee -a /home/$USER/start_apache2.sh 
	echo "netstat -aunt | grep 80"                             | tee -a /home/$USER/start_apache2.sh
	echo '#!/bin/bash'                                         | tee    /home/$USER/stop_apache2.sh
	echo " "                                                   | tee -a /home/$USER/stop_apache2.sh
	echo "cd ~/"                                               | tee -a /home/$USER/stop_apache2.sh
	echo "echo 'Port is 80.'"                                  | tee -a /home/$USER/stop_apache2.sh
	echo "echo 'Web server is at /var/www/html/'"              | tee -a /home/$USER/stop_apache2.sh
	echo "sudo systemctl stop apache2"                         | tee -a /home/$USER/stop_apache2.sh
	echo "cd /home/$USER"                                      | tee -a /home/$USER/stop_apache2.sh 
	echo "netstat -aunt | grep 80"                             | tee -a /home/$USER/stop_apache2.sh
	# Script to stop all dockers
    echo '#!/bin/bash'                                         | tee    /home/$USER/stop_alldockers.sh
    echo "echo 'Will stop all dockers:'"                       | tee -a /home/$USER/stop_alldockers.sh
    echo " "                                                   | tee -a /home/$USER/stop_alldockers.sh
    echo "cd /home/$USER/"                                     | tee -a /home/$USER/stop_alldockers.sh
    echo "docker stop \$(docker ps -q)"                         | tee -a /home/$USER/stop_alldockers.sh
    echo "docker ps"                                           | tee -a /home/$USER/stop_alldockers.sh
    chmod +x *.sh   
    # Folders for start/stop scripts
    mkdir /home/$USER/start
    mkdir /home/$USER/stop
	echo "  "
	echo "   "
	echo "===="
	echo "Will install homebrew"
	echo "===="
	echo "  "
	sudo apt update
    sudo apt install build-essential procps curl file git
	echo | /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> /home/$USER/.bashrc
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
    echo " "
	echo "  "
	echo "  "
	echo "===="
	# Install uv
	echo "===="
	echo "  "
	curl -LsSf https://astral.sh/uv/install.sh | sh
	echo "------"
	echo "Install httpd server"
	echo $password | sudo -S apt-get install apache2 -y
	cd /home/$USER
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/index.html
	sudo mv /home/$USER/index.html  /var/www/html/index.html
	echo '#!/bin/bash'                                         | tee    /home/$USER/start_apache2.sh
	echo " "                                                   | tee -a /home/$USER/start_apache2.sh
	echo "cd ~/"                                               | tee -a /home/$USER/start_apache2.sh
	echo "echo 'Port is 80.'"                                  | tee -a /home/$USER/start_apache2.sh
	echo "echo 'Web server is at /var/www/html/'"              | tee -a /home/$USER/start_apache2.sh
	echo "sudo systemctl restart apache2"                      | tee -a /home/$USER/start_apache2.sh
	echo "cd /home/$USER"                                      | tee -a /home/$USER/start_apache2.sh 
	echo "netstat -aunt | grep 80"                             | tee -a /home/$USER/start_apache2.sh
    
	# Install python 3.13
	echo $password | sudo -S add-apt-repository ppa:deadsnakes/ppa
    echo $password | sudo -S apt update
    # You need both the base package and the venv tool for 3.13
    echo $password | sudo -S apt install python3.13 python3.13-venv

	# Print IP of machine while opening terminal
	echo "hostname -I | awk '{print \$1}'  " >> /home/$USER/.bashrc
	sleep 3
	LINE="  1. Ubuntu updated"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
	sleep 2
    wsl.exe --shutdown
else 
    LINE="  1. Ubuntu updated"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
fi

################
# Install crewai
################

cd /home/$USER
if [ ! -f /home/$USER/crewai_installed.txt ]; then
    # Will try to install Node.js again
	# Source - https://stackoverflow.com/a/60214427
    # Posted by Leonardo Pimentel
    # Retrieved 2026-06-16, License - CC BY-SA 4.0
	export NVM_DIR="$HOME/.nvm"
	[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
	[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
    # Will try to install Node.js again
    nvm install --lts
	nvm use --lts
    echo "  "
        echo "------------"                            
    echo " Will install crewai"                     
    echo "----------"                              
    echo " "
	cd /home/$USER
    sleep 2
	# 1. Switch to your home directory
    cd ~/
    curl -LsSf https://astral.sh/uv/install.sh | sh 
# 2. Compile to a local temp file (which uv deletes instantly anyway)
uv pip compile --system -o ~/temp_reqs.txt -q <(cat <<EOF
crewai
crewai-tools
crewai-cli
langchain
langchain-cli
langchain-openai
langchain-ollama
langchain-community
langchain-experimental
langchain-classic
yfinance
llama-index
llama-index-llms-groq
llama-index-core
llama-index-readers-file
llama-index-embeddings-huggingface
llama-index-experimental
pandas
newsapi-python
crewai[tools]
crewai-tools[mcp]
EOF
)

# 3. Clean up the placeholder file
#rm -f ~/temp_reqs.txt

uv tool install crewai

	# Our project folder
	rm -rf /home/$USER/crewai_pjt 
	mkdir -p /home/$USER/crewai_pjt/data
	
	# Make it writable by any program
	chmod -R 777 /home/$USER/crewai_pjt

    cd crewai_pjt
    uv init
    uv add crewai crewai-tools
	# # c) Now install crewai and other packages using uv
	uv add crewai crewai-tools crewai-cli langchain langchain-cli
	uv add langchain-openai langchain-ollama langchain-community  
	uv add langchain-experimental langchain-classic yfinance 
	uv add llama-index llama-index-llms-groq llama-index-core
	uv add llama-index-readers-file llama-index-embeddings-huggingface  
	uv add llama-index llama-index-experimental pandas
	uv add 'crewai[tools]'  newsapi-python
    uv add 'crewai-tools[mcp]'
	uv add ddgs duckduckgo-search
	uv add llama-index-embeddings-ollama
    uv add llama-index-llms-ollama
	uv add ollama
	uv add "mcp[cli]" pandas-ta alpaca-py
	uv add fastmcp
	cd /home/$USER
	
	# Create script to activate 'crewai_pjt' env
	echo '#!/bin/bash'                                                         | tee     /home/$USER/activate_crewai_env.sh
	echo "echo 'Execute this file as: source activate_crewai_env.sh' "         | tee -a  /home/$USER/activate_crewai_env.sh
	echo "echo 'source /home/$USER/crewai_pjt/.venv/bin/activate' "            | tee -a  /home/$USER/activate_crewai_env.sh
	echo "echo 'Or, as:               . activate_crewai_env.sh' "              | tee -a  /home/$USER/activate_crewai_env.sh
	echo "echo '(Note the change in prompt after activating)' "                | tee -a  /home/$USER/activate_crewai_env.sh
	echo "echo '(To deactivate, just enter the command: deactivate)' "         | tee -a  /home/$USER/activate_crewai_env.sh
	echo "source /home/$USER/crewai_pjt/.venv/bin/activate"                    | tee -a  /home/$USER/activate_crewai_env.sh
	echo "cd /home/$USER/crewai_pjt"                                           | tee -a  /home/$USER/activate_crewai_env.sh

	# Create script to update 'crewai' env
	echo '#!/bin/bash'                                                         | tee     /home/$USER/update_crewai_env.sh
	echo "echo 'Upgradation script will be executed twice.'"                   | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo 'Executing once on my own'"                                     | tee -a  /home/$USER/update_crewai_env.sh
	echo "sleep 3"                                                             | tee -a  /home/$USER/update_crewai_env.sh
	echo "cd /home/$USER"                                                      | tee -a  /home/$USER/update_crewai_env.sh
	echo " uv tool install crewai --upgrade"                                   | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '========'"	                                                   | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo 'Done...first part'"                                            | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '========'"	                                                   | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '  '"	                                                       | tee -a  /home/$USER/update_crewai_env.sh
	echo "sleep 3"                                                             | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo 'Next, change to crewai_pjt env, as: ' "                        | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '                           . activate_crewai_env.sh' "         | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '(Note the change in prompt after activating)' "                | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo 'Then, pl issue the command: ' "                                | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '                        uv tool install crewai --upgrade' "    | tee -a  /home/$USER/update_crewai_env.sh
	echo "echo '  '"	                                                       | tee -a  /home/$USER/update_crewai_env.sh
	


	echo "crewai_installed.txt" > /home/$USER/crewai_installed.txt
	
	LINE="  2. crewai Installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
else 
    LINE="  2. crewai Installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
fi


##################
# Install CUDA toolkit
#################

cd /home/$USER
if [ ! -f /home/$USER/cuda_installed.txt ]; then
    cd /home/$USER
    echo " "
    echo "------------"        
    echo " "
    echo "==>For WSL-Ubuntu ONLY<=="
	# Remove old gpg key
	echo $password | sudo -S  apt-key del 7fa2af80
	# Now follow the instructions as on this page:
	#  https://developer.nvidia.com/cuda-downloads?target_os=Linux&target_arch=x86_64&Distribution=WSL-Ubuntu&target_version=2.0&target_type=deb_local
	# Added on 14th June, 2026
	wget -c https://developer.download.nvidia.com/compute/cuda/repos/wsl-ubuntu/x86_64/cuda-wsl-ubuntu.pin
	echo $password | sudo -S mv cuda-wsl-ubuntu.pin /etc/apt/preferences.d/cuda-repository-pin-600
	wget -c https://developer.download.nvidia.com/compute/cuda/13.3.0/local_installers/cuda-repo-wsl-ubuntu-13-3-local_13.3.0-1_amd64.deb
	echo $password | sudo -S dpkg -i cuda-repo-wsl-ubuntu-13-3-local_13.3.0-1_amd64.deb
	sudo cp /var/cuda-repo-wsl-ubuntu-13-3-local/cuda-*-keyring.gpg /usr/share/keyrings/
	echo $password | sudo -S apt-get update
	sudo apt-get -y install cuda-toolkit-13-3
	sudo apt autoremove -y
	echo "Which NVIDIA driver I have:"
	echo "============================"
	echo "Step-by-step guide for Windows 11:"
	echo "  1.Right-click: on an empty area of your Windows 11 desktop." 
	echo "  2.From the context menu, select NVIDIA Control Panel. "
	echo "  3.In the NVIDIA Control Panel, click on the Help menu in the top-left corner. "
	echo "  4.Select System Information from the dropdown menu. "
	echo "  5.A 'Details' window will open. The driver version will be listed under the Driver Version field. "
	sleep 8
	echo "cuda is installed" > /home/$USER/cuda_installed.txt   # To avoid repeat cuda installation
	LINE="  3. CUDA installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
    sleep 2
	wsl.exe --shutdown
else
   	LINE="  3. CUDA installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
fi

   
##################
# Docker installation-I
#################

cd /home/$USER
if [ ! -f /home/$USER/docker_installed.txt ]; then
    # Ref: https://docs.docker.com/engine/install/ubuntu/
    #      https://docs.docker.com/engine/install/linux-postinstall/
    # Add Docker's official GPG key:
	echo "   "
    echo "Installing docker.."
    sleep 2
    echo $password | sudo -S apt-get update
	sudo rm /etc/apt/sources.list.d/docker.list
	sudo apt-get update
    sudo apt-get install ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc
    # Add the repository to Apt sources:
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
      $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update -y
    sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin  -y
    echo "Docker is installed" > /home/$USER/docker_installed.txt   # To avoid repeat installation
    echo "Ubuntu will be closed/rebooted "
    echo "After opening/restart, execute:"
    sleep 9
	mkdir /home/$USER/docker
    cd /home/$USER/docker
    echo "Download script to print names of docker containers"
    wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/docker/names_dockers.sh
    chmod +x *.sh
	sleep 2
    wsl.exe --shutdown
fi
  

##################
# Docker installation-II
#################

cd /home/$USER
if [ ! -f /home/$USER/docker_installed_1.txt ]; then
    # Ref: https://docs.docker.com/engine/install/ubuntu/
    #      https://docs.docker.com/engine/install/linux-postinstall/
    
	echo "   "
	echo "   "
	echo "Testing if docker is properly installed"
    echo "AND running docker without root privilegs.."
    sleep 2
    # Check if docker installed
    echo $password | sudo -S docker run hello-world
    # Run docker witout root privileges
    sudo groupadd docker
    sudo usermod -aG docker $USER
    #
    sudo chown "$USER":"$USER" /home/"$USER"/.docker -R
    sudo chmod g+rwx "$HOME/.docker" -R
    #
    sudo systemctl disable docker.service
    sudo systemctl disable containerd.service
    #
    # Preparing docker for GPU
    # Ref StackOverflow: https://stackoverflow.com/a/77269071
    # Ref: https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html#installation
    # 1.0 Configure the repository (it is one command):
    curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey |sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg \
    && curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list \
    && sudo apt-get update
    #
    # 2.0 Install the NVIDIA Container Toolkit packages:
    #
    sudo apt-get install -y nvidia-container-toolkit
    #
    # 3.0  Configure the container runtime by using the nvidia-ctk command:
    #
    sudo nvidia-ctk runtime configure --runtime=docker
    #
    # 4.0 Restart the Docker daemon:
    #
    sudo systemctl restart docker
    #
    # Store docker help files
    mkdir /home/$USER/Documents/dockers
    cd /home/$USER/Documents/dockers
    wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/docker/Understanding%20docker%20technology.pdf?raw=true
    wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/docker/docker%20commands.txt?raw=true
    wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/docker/dockers%20in%20brief.pdf?raw=true
    cd /home/$USER/
    #
    echo "Docker installation completed" > /home/$USER/docker_installed_1.txt   # To avoid repeat installation
    echo "Machine will be rebooted "
	# Prevent any docker restarts on OS reboot
    docker update --restart=no $(docker ps -a -q)
    
    LINE="  4. Docker Installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
else
   	LINE="  4. Docker installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
fi



###########################
# Install latest anaconda
# https://askubuntu.com/a/841224
###########################

cd /home/$USER
echo " "
echo " "
DIRECTORY=/home/$USER/anaconda3
if [ ! -d "$DIRECTORY" ]; then
	echo "------------"        
	    DIRECTORY=/home/$USER/anaconda3       # Redundant
	    if [ ! -d "$DIRECTORY" ]; then
			echo "   "
			echo "------"
    		echo "Installing Anaconda.."
			echo "-------"
    		sleep 3
	        CONTREPO=https://repo.continuum.io/archive/
			# In WSL Downloads folder does not exist
			mkdir /home/$USER/Downloads
	        # Stepwise filtering of the html at $CONTREPO
	        # Get the topmost line that matches our requirements, extract the file name.
	        ANACONDAURL=$(wget -q -O - $CONTREPO index.html | grep "Anaconda3-" | grep "Linux" | grep "86_64" | head -n 1 | cut -d \" -f 2)
	        wget -O /home/$USER/Downloads/anaconda.sh $CONTREPO$ANACONDAURL
	        bash /home/$USER//Downloads/anaconda.sh -b -p $HOME/anaconda3
	        rm /home/$USER/Downloads/anaconda.sh
	        echo 'export PATH="/home/$USER/anaconda3/bin:$PATH"' >> /home/$USER/.bashrc 
	        # Reload default profile
	        source /home/$USER/.bashrc
	        conda update conda -y
			# Accept all conda channels
			conda tos accept
			# Install postgresql client
	 		conda install -c conda-forge psycopg2  -y
			# Download script to create conda venv
			wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/quick_flowise_ollama/venv/create_conda_venv.sh -P /home/$USER
		   	chmod +x /home/$USER/*.sh
			chmod +x /home/$USER/start/*.sh
			chmod +x /home/$USER/stop/*.sh
			LINE="  5. Anaconda Installed"
			if ! grep -qF "$LINE" "$FILE"; then
				echo "$LINE" >> "$FILE"
			fi
			sleep 2
			wsl.exe --shutdown
	     else
	        echo "Anaconda is already installed in /home/$USER/anaconda3"
	     fi   
fi	 


#########3
# VectorDB install
##########

cd /home/$USER/
if [ ! -f /home/$USER/vectordb_installed.txt ]; then
	echo " "
	echo " "
	echo "------------" 
    echo " Several Vector DBs would be installed"
	echo "------------"
	sleep 3
	echo "  "
	echo  "  "
					
	###############
	# Meilisearch install
	# Ref: https://www.meilisearch.com/docs/guides/docker
	################
		
	echo "====  "    
	echo "Installing meilisearch vector database using docker"       
	echo "You may be asked for the password. Supply it..."     
	echo "====  "                                                   
	sleep 3
	echo "Installing mellisearch vector database using docker"       
	docker pull getmeili/meilisearch:latest
	docker run -d --rm \
			   -p 7700:7700 \
			   -v $(pwd)/meili_data:/meili_data \
				 getmeili/meilisearch:latest
	echo "Mellisearch installed"
	echo '#!/bin/bash'                                         | tee    /home/$USER/start/start_meilisearch.sh
	echo " "                                                   | tee -a /home/$USER/start/start_meilisearch.sh
	echo "cd ~/"                                               | tee -a /home/$USER/start/start_meilisearch.sh
	echo "echo ' '"                                            | tee -a /home/$USER/start/start_meilisearch.sh  
	echo "echo '=====Useful info========'"                     | tee -a /home/$USER/start/start_meilisearch.sh  
	echo "echo 'Port is: 7700'"                                | tee -a /home/$USER/start/start_meilisearch.sh
	echo "echo 'Data folder is: /home/$USER/meili_data'"       | tee -a /home/$USER/start/start_meilisearch.sh
	echo "echo 'Access in flowise as: http://<hostIP>:7700'"   | tee -a /home/$USER/start/start_meilisearch.sh
	echo "echo 'Press ctrl+c to terminate'"                    | tee -a /home/$USER/start/start_meilisearch.sh  
	echo "echo '================='"                            | tee -a /home/$USER/start/start_meilisearch.sh  
	echo "sleep 4"                                             | tee -a /home/$USER/start/start_meilisearch.sh  
	echo "docker run -d --rm -p 7700:7700 -v $(pwd)/meili_data:/meili_data   getmeili/meilisearch:latest"  | tee  -a  /home/$USER/start/start_meilisearch.sh
	ln -sT /home/$USER/start/start_meilisearch.sh    /home/$USER/start_meilisearch.sh 
	echo "meilisearch_installed.txt"   >   meilisearch_installed.txt
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	sleep 2
	LINE="  6. Meilisearch installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
				
	##########################
	### Install chromadb docker
	# Ref: https://docs.trychroma.com/production/containers/docker
	#      https://cookbook.chromadb.dev/strategies/cors/
	##########################
	
	cd /home/$USER
	echo "   "
	echo "------------"   
	echo "Installing chromadb.."
    sleep 2
	# Write chroma start script
	echo '#!/bin/bash'                                         | tee    /home/$USER/start_chroma.sh  
	echo " "                                                   | tee -a /home/$USER/start_chroma.sh  
	echo "cd ~/"                                               | tee -a /home/$USER/start_chroma.sh  
	echo "echo 'Chromadb will be available at port 8000'"      | tee -a /home/$USER/start_chroma.sh 
	echo "echo 'Data dir is ~/chroma_data/'"                   | tee -a /home/$USER/start_chroma.sh 
	echo "echo 'In flowise, access it as: http://hostip:8000'"                   | tee -a /home/$USER/start_chroma.sh 
	echo " docker run -d --rm --network host -e CHROMA_SERVER_CORS_ALLOW_ORIGINS='["http://localhost:3000"]' -v /home/$USER/chroma_data:/chroma/chroma -p 8000:8000 --name chroma  chromadb/chroma:1.0.20 "   | tee -a /home/$USER/start_chroma.sh 

	# Pulling chromadb docker image  
	cd /home/$USER/
	echo " "                                       
	echo " Pulling chromadb docker image"          
	# Refer: https://cookbook.chromadb.dev/strategies/cors/
	docker run -d --rm --network host -e CHROMA_SERVER_CORS_ALLOW_ORIGINS='["http://localhost:3000"]' -v /home/$USER/chroma_data:/chroma/chroma -p 8000:8000 --name chroma  chromadb/chroma:1.0.20 
	echo "------------"                            
	echo " "                                       
	echo "chromadb_installed" > /home/$USER/chromadb_installed.txt
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	sleep 2
	LINE="  7. chromadb installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
		
	##########################
	### Install FAISS library
	##########################
	
	echo "  "
	echo  "   "
	echo "------------"   
	echo "Installing FAISS.."
    sleep 3
	echo " "
	echo "While using flowise, the 'Base Path to Load' which needs to be spcified"
	echo "is of the folder where data files will be saved. Consider this as the "
	echo "location of FAISS database for that application."
	echo "=============="
	echo " "
	sleep 8
	# Create venv for FAISS
	python3 -m venv /home/$USER/faiss
	source /home/$USER/faiss/bin/activate
	pip install --upgrade pip
	pip3 install faiss-cpu
	deactivate
	## Script to activate FAISS library
	echo '#!/bin/bash'                                                      > /home/$USER/start/activate_faiss.sh
	echo " "                                                                >> /home/$USER/start/activate_faiss.sh
	echo "cd ~/"                                                            >> /home/$USER/start/activate_faiss.sh
	echo "echo 'Activate FAISS library, as:'"                                >> /home/$USER/start/activate_faiss.sh                           
	echo "echo 'source /home/$USER/start/activate_faiss.sh'"                 >> /home/$USER/start/activate_faiss.sh
	echo "echo 'To deactivate issue just the command: deactivate'"           >> /home/$USER/start/activate_faiss.sh
	echo "source /home/$USER/faiss/bin/activate"                             >> /home/$USER/start/activate_faiss.sh
	deactivate
	echo "FAISS library installed at /home/$USER/faiss/"
	echo "FAISS stores its data files 'docstore.json' and 'faiss.index' here."
	# FAISS download data-cleaning script
	cd /home/$USER/
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/faiss/empty_faiss_database.sh
	chmod +x *.sh
	chmod +x /home/$USER/start/*.sh
	echo "faiss_installed.txt" > /home/$USER/faiss_installed.txt
	sleep 2
	LINE="  8. FAISS installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi

    ###############
	# Qdrant install
	# Webui avaiable at: http://localhost:6333/dashboard
	# Ref: https://milvus.io/docs/install_standalone-docker.md
	################

    # 1. Pull the latest Qdrant image
    docker pull qdrant/qdrant

    # 2. Run the container with persistent local storage
    docker run -d --name qdrant \
                  -p 6333:6333 \
                  -p 6334:6334 \
                  -v "$(pwd)/qdrant_storage:/qdrant/storage:z" \
                   qdrant/qdrant

    # Our qdrant start script		
	echo '#!/bin/bash'                                         | tee    /home/$USER/start_qdrant.sh
	echo " "                                                   | tee -a /home/$USER/start_qdrant.sh
	echo "cd ~/"                                               | tee -a /home/$USER/start/start_qdrant.sh
	echo "echo 'Ports are: 6333 and 6334.'"                    | tee -a /home/$USER/start/start_qdrant.sh
	# echo "echo 'Data is in /home/$USER/volumes/milvus/'"                   | tee -a /home/$USER/start/start_qdrant.sh
	echo "echo 'Access in applications as: http://<hostIP>:6333.'"           | tee -a /home/$USER/start/start_qdrant.sh
	#echo 'docker run -d --name qdrant -p 6333:6333 -p 6334:6334 -v "$(pwd)/qdrant_storage:/qdrant/storage:z" qdrant/qdrant' | tee -a /home/$USER/start_qdrant.sh
	echo 'docker start qdrant'                                               | tee -a /home/$USER/start_qdrant.sh
	echo "netstat -aunt | grep 6333"                           | tee -a /home/$USER/start_qdrant.sh 
	# Stop script		
	echo '#!/bin/bash'                                         | tee    /home/$USER/stop_qdrant.sh 
	echo " "                                                   | tee -a /home/$USER/stop_qdrant.sh 
	echo "cd ~/"                                               | tee -a /home/$USER/stop_qdrant.sh 
	echo "docker stop qdrant"                                  | tee -a /home/$USER/stop_qdrant.sh 
	echo "netstat -aunt | grep 6333"                           | tee -a /home/$USER/stop_qdrant.sh 

	
	################
	# Install postgresql and sqlite3
	# https://stackoverflow.com/questions/18223665/postgresql-query-from-bash-script-as-database-user-postgres
	################
	
	echo " "
	echo " "
	cd /home/$USER/
	
	# Install postgresql server 
	echo "------------"   
	echo "Installing postgresql and sqlite3"
	sleep 3
	echo $password | sudo -S  apt install postgresql postgresql-contrib sqlite3   -y
    
    # Install pgsql-http extension
	# Needed to trigger webhooks
	# https://github.com/pramsey/pgsql-http
	# Wouldn't it be nice to be able to write a trigger
	#  that called a web service? Either to get back a 
	#   result, or to poke that service into refreshing 
	#    itself against the new state of the database?
    # Clone the official repository
    git clone https://github.com/pramsey/pgsql-http.git
    cd pgsql-http
    # Compile and install
    make
    sudo make install

	# Postgresql start/stop script
	# Start script
	echo '#!/bin/bash'                                                      > /home/$USER/start_postgresql.sh  
	echo " "                                                               >> /home/$USER/start_postgresql.sh  
	echo "cd ~/"                                                           >> /home/$USER/start_postgresql.sh  
	echo "echo 'postgresql will be available on port 5432'"                >> /home/$USER/start_postgresql.sh  
	echo "sudo systemctl start postgresql.service"                         >> /home/$USER/start_postgresql.sh  
	echo "sleep 2"                                                         >> /home/$USER/start_postgresql.sh  
	echo "netstat -aunt | grep 5432"                                       >> /home/$USER/start_postgresql.sh  
	
	# Stop script
	echo '#!/bin/bash'                                                      > /home/$USER/stop_postgresql.sh  
	echo " "                                                               >> /home/$USER/stop_postgresql.sh  
	echo "cd ~/"                                                           >> /home/$USER/stop_postgresql.sh  
	echo "sudo systemctl stop postgresql.service"                          >> /home/$USER/stop_postgresql.sh  
	echo "sleep 2"                                                         >> /home/$USER/stop_postgresql.sh  
	echo "netstat -aunt | grep 5432"                                       >> /home/$USER/stop_postgresql.sh  
	
	mkdir /home/$USER/psql
	cd /home/$USER/psql
	
	# Script to create sqlite database
	# A small help script
	echo '#!/bin/bash'                                                     > /home/$USER/create_sqlite_db.sh 
	echo " "                                                               >> /home/$USER/create_sqlite_db.sh 
	echo "# Create sqlite3 database"                                       >> /home/$USER/create_sqlite_db.sh 
	echo " "                                                               >> /home/$USER/create_sqlite_db.sh  
	echo " "                                                               >> /home/$USER/create_sqlite_db.sh 
	echo "echo 'How to create sqlite3 database?'"                          >> /home/$USER/create_sqlite_db.sh 
	echo "echo 'To create database: mydatabase.db'"                        >> /home/$USER/create_sqlite_db.sh 
	echo "echo 'issue command:'"                                           >> /home/$USER/create_sqlite_db.sh 
	echo "echo '         sqlite3 mydatabase.db'"                           >> /home/$USER/create_sqlite_db.sh 
	echo " "                                                               >> /home/$USER/create_sqlite_db.sh 
	chmod +x *.sh
	
	#############
	# psql related
	# Download help scripts that will inturn, help create user and password
	# in postgresql
	##############
	cd /home/$USER/
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/createpostgresuser.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/show_postgres_databases.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/createvectordb.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/delete_postgres_db.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/psql.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/postgres_notes.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/permit_remote_con.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/createdatabase.sh
	chmod +x /home/$USER/*.sh
	
	# Create symlinks
	cd /home/$USER/psql
	ln -sT /home/$USER/createpostgresuser.sh         createpostgresuser.sh
	ln -sT /home/$USER/show_postgres_databases.sh    show_postgres_databases.sh
	ln -sT /home/$USER/createvectordb.sh             createvectordb.sh
	ln -sT /home/$USER/delete_postgres_db.sh         delete_postgres_db.sh
	ln -sT /home/$USER/psql.sh                       psql.sh
	ln -sT /home/$USER/permit_remote_con.sh          permit_remote_con.sh
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/tableInfo.md
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/n8nModels/7.Postgres%20related/AIAgentSQLGeneration.sql
	cd /home/$USER
	
	###########
	## Add postgres vector storage capability
	############
	# Add vector storage capability to postgres
	# My version of postgres db is 14.
	# (Check as: pg_config --version)
	# Install a needed package (depending upon your version of postgres)
	# Check version as: pg_config --version
	# Assuming version 16
	pg_config --version    # Version is 16.9 so install: postgresql-server-dev-16 
	psql -V | awk '{print $3}' |  cut -d '.' -f 1 | tr -d '\n'
	version=$(psql -V | awk '{print $3}' |  cut -d '.' -f 1 | tr -d '\n')
	sudo apt install postgresql-server-dev-$version  -y
	#sudo apt install postgresql-server-dev-16  -y
	# Ref: https://github.com/pgvector/pgvector
	cd /tmp
	git clone --branch v0.8.1 https://github.com/pgvector/pgvector.git
	cd pgvector
	make
	echo $password | sudo -S  make install 

	# Create user ashok and database ashok
	cd /home/$USER/
	# Creating user 'ashok', owning database 'ashok'. 
	# Creating user 'harnal', owning database 'harnal'. 
	echo " "
	echo " "
	echo "========="
	echo "Creating user 'ashok' owning database 'ashok'"
	echo "Creating user 'harnal' and database 'harnal'"
	echo "User 'ashok' has password: ashok"
	echo "User 'harnal' has password: harnal"
	echo "Database 'ashok' can also be used as vector database"
	echo "Database 'harnal' can also be used as vector database"
	echo "Similarly we have users gautam and ganesh:"
	echo "Each one of them has db creation powers"
	echo "========="
	echo " "
	echo " "
	sleep 5
    echo "Set password for postgres user"
	echo $password | sudo -S -u postgres psql -c "ALTER USER postgres PASSWORD 'postgres';"
	# Create first ubuntu user
	echo $password | sudo -S useradd -m -s /bin/bash harnal
	sudo -u postgres psql -c 'create user harnal ;'
	sudo -u postgres psql -c 'CREATE DATABASE harnal WITH OWNER = harnal;  '
	sudo -u postgres psql -c 'grant all privileges on database harnal to harnal;'
	sudo -u postgres psql -c "alter user harnal with encrypted password 'harnal';"
	sudo -u postgres psql -c "CREATE EXTENSION vector;" -d harnal
	sudo -u postgres psql -c "ALTER USER harnal WITH CREATEDB;"
	echo "===="
	echo $password | sudo -S useradd -m -s /bin/bash ashok
	sudo -u postgres psql -c 'create user ashok ;'
	sudo -u postgres psql -c 'CREATE DATABASE ashok WITH OWNER = ashok;  '
	sudo -u postgres psql -c 'grant all privileges on database ashok to ashok;'
	sudo -u postgres psql -c "alter user ashok with encrypted password 'ashok';"
	sudo -u postgres psql -c "CREATE EXTENSION vector;" -d ashok
	sudo -u postgres psql -c "ALTER USER ashok WITH CREATEDB;"
	echo "===="
	sudo useradd -m -s /bin/bash gautam
	sudo -u postgres psql -c 'create user gautam ;'
	sudo -u postgres psql -c 'CREATE DATABASE gautam WITH OWNER = gautam;  '
	sudo -u postgres psql -c 'grant all privileges on database gautam to gautam;'
	sudo -u postgres psql -c "alter user gautam with encrypted password 'gautam';"
	sudo -u postgres psql -c "CREATE EXTENSION vector;" -d gautam
	sudo -u postgres psql -c "ALTER USER gautam WITH CREATEDB;"
	echo "===="
	sudo useradd -m -s /bin/bash ganesh
	sudo -u postgres psql -c 'create user ganesh ;'
	sudo -u postgres psql -c 'CREATE DATABASE ganesh WITH OWNER = ganesh;  '
	sudo -u postgres psql -c 'grant all privileges on database ganesh to ganesh;'
	sudo -u postgres psql -c "alter user ganesh with encrypted password 'ganesh';"
	sudo -u postgres psql -c "CREATE EXTENSION vector;" -d ganesh
	sudo -u postgres psql -c "ALTER USER ganesh WITH CREATEDB;"
	echo "===="
	echo "===="
	echo "Create user ravi, password ravi, database ravi and a table, distributors, with few rows"
	echo "In the same database, creating linked tables: s,p,j,spj with data"
	echo "See as: ./psql.sh ; \c ravi ; select * from spj ; ' "
	sleep 3
	sudo useradd -m -s /bin/bash ravi
	sudo -u postgres psql -c 'create user ravi ;'
	sudo -u postgres psql -c 'CREATE DATABASE ravi WITH OWNER = ravi;  '
	sudo -u postgres psql -c "alter user ravi with encrypted password 'ravi';"
	sudo -u postgres psql -c "ALTER USER ravi WITH CREATEDB;"
	#
	cd /home/$USER/psql
	rm  /home/$USER/psql/simpleTable.sql
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/simpleTable.sql
	cd /home/$USER
	PGPASSWORD="ravi"  psql -U ravi -d ravi -h localhost -f /home/$USER/psql/simpleTable.sql
	#
    # Create chinook database and data
	# Ref: https://github.com/neondatabase/postgres-sample-dbs/tree/main?tab=readme-ov-file#chinook-database
	echo "===="
	echo "Create user chinook, password chinook, database chinook with many rows"
	echo "In the same database, creating multiple linked tables. Use pgAdmin4 to view data"
	echo "All table names and column names are in double quotes"
	echo 'Check as: ./psql.sh ; \c chinook ; select * from "Album" ; OR select * from "Artist" ; '
	sleep 3
	sudo useradd -m -s /bin/bash chinook
	sudo -u postgres psql -c 'create user chinook ;'
	sudo -u postgres psql -c 'CREATE DATABASE chinook WITH OWNER = chinook;  '
	sudo -u postgres psql -c "alter user chinook with encrypted password 'chinook';"
	sudo -u postgres psql -c "ALTER USER chinook WITH CREATEDB;"
	#
	cd /home/$USER/psql
	rm  /home/$USER/psql/chinook.sql
	# Original is here: 
	# wget -c https://raw.githubusercontent.com/neondatabase/postgres-sample-dbs/main/chinook.sql
	# With double quotes removed
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/pgadmin4.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/psql/chinook.sql
	cd /home/$USER
	PGPASSWORD="chinook"  psql -U chinook -d chinook -h localhost -f /home/$USER/psql/chinook.sql


	#sudo -u postgres psql -c "\du" 
	#sudo -u postgres psql -c "\l"

	# Finally change postgresql.conf and pg_hba.conf and make them highly permissive
	version=$(psql -V | awk '{print $3}' |  cut -d '.' -f 1 | tr -d '\n')
	cd /etc/postgresql/$version/main
	echo "listen_addresses = '*'" | sudo tee -a /etc/postgresql/$version/main/postgresql.conf
	echo "host    all             all             0.0.0.0/0               scram-sha-256" | sudo tee -a /etc/postgresql/$version/main/pg_hba.conf
	sudo systemctl restart postgresql
	#
	# Download RAG data files
	mkdir -p /home/$USER/Documents/data
	cd /home/$USER/Documents/data
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/bertrandRusselEssays.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/goodWriting.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/iWorkedOnEssay.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/sherlockHolmes.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/slyFox.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/essays/threewishes.txt
	cd /home/$USER
	echo "postgresql installed" > /home/$USER/postgresql_installed.txt

	LINE="  9. PostgreSQL installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi

	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	sleep 2
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	sleep 3
			
	echo "vectordb_installed.txt" > /home/$USER/vectordb_installed.txt
	wsl.exe --shutdown
else
    echo "  "
fi	


##########################
### n8n docker
##########################

# Refer: https://github.com/n8n-io/n8n?tab=readme-ov-file#quick-start
# Workflow automation with n8n:
#                https://community.n8n.io/tags/c/tutorials/28/course-beginner

echo "  "
echo "   "
cd /home/$USER/
if [ ! -f /home/$USER/n8n_installed.txt ]; then
	echo " "
	echo " "
	echo "------------"   
	echo "Installing n8n docker"
	echo "------------"   
	cd ~/
	mkdir /home/$USER/n8n  # Redundant step
	#cd /home/$USER/n8n
	# Volumes are automatically created below: /var/lib/docker/volumes/
	#                                         /var/lib/docker/volumes/n8n_data/_data
	docker volume create n8n_data
	#   https://nodejs.org/api/cli.html#--max-old-space-sizesize-in-megabytes
	#   https://docs.n8n.io/hosting/scaling/memory-errors/#increase-old-memory
	# Access at localhost:5678
	# --rm implies remove docker when stopped. So docker will not show up in 'docker ps -a' call
	# docker run -it -d --rm  --network host   --name n8n -p 5678:5678 -e NODE_OPTIONS="--max-old-space-size=4096" --network host  -v n8n_data:/home/$USER/n8n/node/.n8n docker.n8n.io/n8nio/n8n
	# Access at localhost:5678

    IP_ADDRESS=$(hostname -I | awk '{print $1}')
	# Fallback mechanism if hostname -I returns empty (common on macOS or minimal Linux)
	if [ -z "$IP_ADDRESS" ]; then
		IP_ADDRESS=$(ip route get 1 // | awk '{print $7}')
	fi
	# Print the detected IP for visibility
	echo "Detected Local IP Address: $IP_ADDRESS"

	docker run -it -d --rm \
				--name n8n \
					-p 5678:5678 \
					-e NODE_OPTIONS="--max-old-space-size=4096" \
					-e WEBHOOK_URL="http://${IP_ADDRESS}:5678/" \
				   --network host   \
					-v /home/$USER/.n8n:/home/node/.n8n \
					docker.n8n.io/n8nio/n8n

    echo $password | sudo chown -R 1000:1000 /home/$USER/.n8n
	IP_ADDRESS=$(hostname -I | awk '{print $1}')
	# n8n start script for Ubuntu
	echo '#!/bin/bash'                                                                                                        > /home/$USER/start_n8n.sh
	echo " "                                                                                                                  >> /home/$USER/start_n8n.sh
	echo "IP_ADDRESS=\$(hostname -I | awk '{print \$1}')"                                                                     >> /home/$USER/start_n8n.sh        
	echo "echo '1. Access n8n at port 5678. Wait...starting...'"                                                              >> /home/$USER/start_n8n.sh
	echo "echo '2. Update n8n as:            ./update_n8n.sh'"                                                                >> /home/$USER/start_n8n.sh
	echo "echo '3. Stop n8n as:              docker stop n8n'"                                                                >> /home/$USER/start_n8n.sh
	echo "echo '4. Delete all workflows as:  sudo rm -rf .n8n/ '"                                                             >> /home/$USER/start_n8n.sh
	echo "echo '5. Reset n8n login:          ./reset_n8n.sh'"                                                                 >> /home/$USER/start_n8n.sh
	echo "echo '6. Memory usage: Use \"top -u $USER\" OR \"free -g \" '"                                                      >>  /home/$USER/start_n8n.sh
	echo "sleep 4"                                                                                                             >> /home/$USER/start_n8n.sh
	#echo "docker run -it -d --rm --name n8n -p 5678:5678 -e WEBHOOK_URL=\"http://${IP_ADDRESS}:5678/\" -e NODE_OPTIONS=\"--max-old-space-size=4096\" --network host -v n8n_data:/home/node/.n8n docker.n8n.io/n8nio/n8n"   >> /home/$USER/start_n8n.sh
	echo "docker run -it -d --rm --name n8n -p 5678:5678 -e WEBHOOK_URL=\"http://$IP_ADDRESS:5678/\" -e NODE_OPTIONS=\"--max-old-space-size=4096\" --network host -v /home/ashok/.n8n:/home/node/.n8n docker.n8n.io/n8nio/n8n"   >> /home/$USER/start_n8n.sh
	echo "echo '  '"                                              >> /home/$USER/start_n8n.sh
	echo "echo '======NOTE==='"                                   >> /home/$USER/start_n8n.sh
	echo "echo 'if n8n does not get started, issue command:'"     >> /home/$USER/start_n8n.sh
	echo "echo '     sudo chown -R 1000:1000 /home/$USER/.n8n'"   >> /home/$USER/start_n8n.sh
	echo "echo ' And restart n8n using this very command'"        >> /home/$USER/start_n8n.sh
	echo "echo '======NOTE==='"                                   >> /home/$USER/start_n8n.sh
	echo "echo 'n8n version is'"                                  >> /home/$USER/start_n8n.sh
	echo "docker exec -it n8n n8n --version"  					  >> /home/$USER/start_n8n.sh
	echo "echo \"\"\${IP_ADDRESS}\"\""                            >> /home/$USER/start_n8n.sh
	echo "sleep 3"                                                >> /home/$USER/start_n8n.sh
	echo "netstat -aunt | grep 5678"                              >> /home/$USER/start_n8n.sh
		
	# Reset n8n password
    echo '#!/bin/bash'                                          >  /home/$USER/reset_n8n.sh
    echo " "                                                   >> /home/$USER/reset_n8n.sh
	echo "if (echo > /dev/tcp/127.0.0.1/5678) >/dev/null 2>&1; then"   >> /home/$USER/reset_n8n.sh
    echo "echo 'Port 5678 is listening'  "                             >> /home/$USER/reset_n8n.sh
    echo "else"                                                        >> /home/$USER/reset_n8n.sh
    echo "echo 'Port 5678 is closed or not responding. First start n8n.'"    >> /home/$USER/reset_n8n.sh
	echo "echo 'Exiting....'"                                          >> /home/$USER/reset_n8n.sh
    echo "exit 1 "                                                     >> /home/$USER/reset_n8n.sh
    echo "fi"                                                          >> /home/$USER/reset_n8n.sh
    echo "docker exec -it n8n n8n user-management:reset"       >> /home/$USER/reset_n8n.sh
    echo "sleep 3"                                             >> /home/$USER/reset_n8n.sh
    echo "netstat -aunt | grep 5678"                           >> /home/$USER/reset_n8n.sh
    echo "echo '==**====**====='"                              >> /home/$USER/reset_n8n.sh
    echo "echo 'For uniformity, keep details as follows:'"     >> /home/$USER/reset_n8n.sh
    echo "echo '   email:       ashok@fsm.ac.in'"              >> /home/$USER/reset_n8n.sh
    echo "echo '   First Name:  ashok'"                        >> /home/$USER/reset_n8n.sh
    echo "echo '   Last Name:   harnal'"                       >> /home/$USER/reset_n8n.sh
    echo "echo '   password:   Ashok@12345'"                   >> /home/$USER/reset_n8n.sh
    echo "echo '==**====**====='"                              >> /home/$USER/reset_n8n.sh
	
	# Hard Reset n8n password
    echo '#!/bin/bash'                                          > /home/$USER/hard_reset_n8n.sh
    echo " "                                                   >> /home/$USER/hard_reset_n8n.sh
	echo "echo 'Stopping n8n, if started'"                     >> /home/$USER/hard_reset_n8n.sh
    echo "docker stop n8n"                                     >> /home/$USER/hard_reset_n8n.sh
    echo "sleep 3"                                             >> /home/$USER/hard_reset_n8n.sh
	echo "sudo rm -rf /home/$USER/.n8n"						   >> /home/$USER/hard_reset_n8n.sh
	echo "echo 'Restarting n8n'"                               >> /home/$USER/hard_reset_n8n.sh
	echo "bash start_n8n.sh"                                   >> /home/$USER/hard_reset_n8n.sh
	echo "sleep 3"                                             >> /home/$USER/hard_reset_n8n.sh
	echo "sudo chown -R 1000:1000 /home/$USER/.n8n"            >> /home/$USER/hard_reset_n8n.sh
	echo "echo 'Done...'"                                      >> /home/$USER/hard_reset_n8n.sh
	echo "sleep 3"                                             >> /home/$USER/hard_reset_n8n.sh
	echo "echo 'Starting n8n again...'"                        >> /home/$USER/hard_reset_n8n.sh
	echo "bash start_n8n.sh"   >> /home/$USER/hard_reset_n8n.sh
    echo "echo '==**====**====='"                              >> /home/$USER/hard_reset_n8n.sh
    echo "echo 'For uniformity, keep details as follows:'"     >> /home/$USER/hard_reset_n8n.sh
    echo "echo '   email:       ashok@fsm.ac.in'"              >> /home/$USER/hard_reset_n8n.sh
    echo "echo '   First Name:  ashok'"                        >> /home/$USER/hard_reset_n8n.sh
    echo "echo '   Last Name:   harnal'"                       >> /home/$USER/hard_reset_n8n.sh
    echo "echo '   password:   Ashok@12345'"                   >> /home/$USER/hard_reset_n8n.sh
    echo "echo '==**====**====='"                              >> /home/$USER/hard_reset_n8n.sh
	echo "sleep 3"                                             >> /home/$USER/hard_reset_n8n.sh
	echo "netstat -aunt | grep 5678"                           >> /home/$USER/hard_reset_n8n.sh
	
	
	# update n8n
    echo '#!/bin/bash'                                          >  /home/$USER/update_n8n.sh
    echo " "                                                   >> /home/$USER/update_n8n.sh
    echo "docker stop n8n"                                     >> /home/$USER/update_n8n.sh
	echo "echo ' Updating n8n'"                               >> /home/$USER/update_n8n.sh
    echo "sleep 3"                                             >> /home/$USER/update_n8n.sh
    echo "netstat -aunt | grep 5678"                           >> /home/$USER/update_n8n.sh
    echo "echo '==**====**====='"                              >> /home/$USER/update_n8n.sh
    echo "docker pull docker.n8n.io/n8nio/n8n "                >> /home/$USER/update_n8n.sh
    echo "echo '   n8n updated'"                               >> /home/$USER/update_n8n.sh
	# n8n community nodes
	echo '#!/bin/bash'                                                                                                        > /home/$USER/comm_node_n8n.sh
	echo " "                                                                                                                  >> /home/$USER/comm_node_n8n.sh
	echo "echo 'List of community nodes to install:'"                                                                         >> /home/$USER/comm_node_n8n.sh
	echo "echo 'n8n community nodes available at:'"                                                                           >> /home/$USER/comm_node_n8n.sh
	echo "echo '==>    https://ncnodes.com/packages'"                                                                          >> /home/$USER/comm_node_n8n.sh
	echo "echo '  1. n8n-nodes-crawl4ai-enhanced'"                                                                             >> /home/$USER/comm_node_n8n.sh
	echo "sleep 9"                                                                                                             >> /home/$USER/comm_node_n8n.sh
	# n8n start script for WSL
	echo '#!/bin/bash'                                                                                                         > /home/$USER/start_wsl_n8n.sh
	echo " "                                                                                                                   >> /home/$USER/start_wsl_n8n.sh
	echo "echo 'Access n8n at port 5678. Wait...starting...'"                                                                 >> /home/$USER/start_wsl_n8n.sh
	#echo "echo 'To stop it, issue command: cd /home/$USER/n8n/ ; docker stop n8n'"                                             >> /home/$USER/start_wsl_n8n.sh
	echo "sleep 9"                                                                                                             >> /home/$USER/start_wsl_n8n.sh
	#echo "cd /home/$USER/n8n"                                                                                                  >> /home/$USER/start_wsl_n8n.sh
	# REf: https://community.n8n.io/t/communication-issue-between-n8n-and-ollama-on-ubuntu-installed-on-windows/48285/6
	#echo "docker run -d -it --rm --network host --name n8n -p 5678:5678  -e NODE_OPTIONS=\"--max-old-space-size=4096\" -v /home/$USER/n8n_data:/home/$USER/n8n/node/.n8n docker.n8n.io/n8nio/n8n"  >> /home/$USER/start_wsl_n8n.sh
	echo "docker run -it -d --rm --name n8n -p 5678:5678 -e NODE_OPTIONS=\"--max-old-space-size=4096\" --network host -v n8n_data:/home/node/.n8n docker.n8n.io/n8nio/n8n"   >> /home/$USER/start_wsl_n8n.sh
	cd ~/
	#ln -sT /home/$USER/start_n8n.sh start_n8n.sh
	#ln -sT /home/$USER/start_wsl_n8n.sh    start_wsl_n8n.sh
	mkdir -p /home/$USER/Documents/n8n
	cd /home/$USER/Documents/n8n
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/1.simpleCalculator/Calculator_AI_Agent_with_smtp_III.json?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/1.simpleCalculator/Calculator_AI_Agent_II.json?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/2.twilio/quickstart-twilio.pdf?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/2.twilio/checking%20website%20status%20using%20twilio.pdf?raw=true
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/2.twilio/check_website_status.json
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/4.forms_and_SMTP/form_to_smtp_node.json
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/6.looping/Simple%20RAG%20flow.json
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/6.looping/Rag%20Flow-I.json
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/7.postgresql_related/Postgres%20nodes.json
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/7.postgresql_related/Postgres%20with%20ai%20agent.json
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/Build%20Your%20Very%20First%20Workflow%20in%20n8n.pdf?raw=true
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/n8n/3.webScrapping/web_scrapping_and_summarization-I.json
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/n8n/3.webScrapping/web_scrapping.pdf?raw=true
	echo "n8n_installed" > /home/$USER/n8n_installed.txt
	cd /home/$USER
	sleep 3
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	echo "n8n_installed.txt "  > /home/$USER/n8n_installed.txt

	LINE="  10. n8n Installed"
	if ! grep -qF "$LINE" "$FILE"; then
		echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
fi




# Install python3.13 for crewai
# Anaconda installs python3.14 or higher
cd /home/$USER
DIRECTORY=/home/$USER/anaconda3
if [ -d "$DIRECTORY" ]; then
	if [ ! -f /home/$USER/python3.13_installed.txt ]; then
		# Install python3.13 for crewai
		conda activate base
		conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main
        conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r
		yes a | conda install -y python=3.13
		echo "python3.13_installed.txt" > /home/$USER/python3.13_installed.txt
	fi	
else
    echo "Directory $DIRECTORY does not exist."
fi

##########################
### ollama docker
##########################

echo " "
echo " "
echo "  "
echo "   "
cd /home/$USER/
if [ ! -f /home/$USER/ollama_installed.txt ]; then
	echo " "
	echo " "
	echo "------------"   
	echo " Installing Ollama docker"
	sleep 2
	cd /home/$USER/
	
	# Start ollama docker in future
	echo '#!/bin/bash'                                                                                        > /home/$USER/start_ollama.sh
	echo " "                                                                                                  >> /home/$USER/start_ollama.sh
	echo "echo '==========Help: HowTo=============='"                                                         >> /home/$USER/start_ollama.sh
	echo "echo '1. Stop ollama docker, as: docker stop ollama'"                                               >> /home/$USER/start_ollama.sh
	echo "echo '2. Ollama is at port 11434'"                                                                  >> /home/$USER/start_ollama.sh
	echo "echo '3. Pull model from ollama library: ollama pull <modelName'"                                   >> /home/$USER/start_ollama.sh
	echo "echo '4. Run ollama model as: ollama run <modelName'"                                               >> /home/$USER/start_ollama.sh
	echo "echo '5. Alias for command=> docker exec -it ollama => has a name: ollama'"                         >> /home/$USER/start_ollama.sh
	echo " "                                                                                                  >> /home/$USER/start_ollama.sh
	echo "echo '========'"                                                                                     >> /home/$USER/start_ollama.sh
	echo "echo '6. Access ollama, as:'"                                                                       >> /home/$USER/start_ollama.sh
	echo "echo '       http://host.docker.internal:11434'"                                                    >> /home/$USER/start_ollama.sh
	echo "echo '   Or as:'"                                                                                   >> /home/$USER/start_ollama.sh
	echo "echo '       http://hostip:11434 '"                                                                 >> /home/$USER/start_ollama.sh
	echo "echo '    Get your IP (in either WSL or in ubuntu) as the Ist address of:'"                         >> /home/$USER/start_ollama.sh
	echo "echo '         hostnae -I'"                                                                         >> /home/$USER/start_ollama.sh
	echo "echo '========'"                                                                                    >> /home/$USER/start_ollama.sh
	echo " "                                                                                                  >> /home/$USER/start_ollama.sh
	echo "echo '7. Pulled models are available at /var/lib/docker/volumes/ollama/ '"                          >> /home/$USER/start_ollama.sh
	echo "echo '8. Remember ollama is now an alias NOT the actual command '"                                  >> /home/$USER/start_ollama.sh
	echo "echo '  '"                                                                                          >> /home/$USER/start_ollama.sh
	echo "echo '  '"                                                                                          >> /home/$USER/start_ollama.sh
	echo "echo 'IP:  '"                                                                                       >> /home/$USER/start_ollama.sh
	echo " hostname -I | awk '{ print \$1 }'"                                                                 >> /home/$USER/start_ollama.sh
	echo "sleep 3"                                                                                            >> /home/$USER/start_ollama.sh
	echo "echo '  '"                                                                                          >> /home/$USER/start_ollama.sh
	echo "docker start ollama "                                                                               >> /home/$USER/start_ollama.sh    
	# Script to stop ollama
	echo '#!/bin/bash'                                                                                        > /home/$USER/stop_ollama.sh
	echo " "                                                                                                  >> /home/$USER/stop_ollama.sh
	echo "docker stop ollama "                                                                                >> /home/$USER/stop_ollama.sh      
	chmod +x /home/$USER/*.sh
	# For model storage local folder ollama is mounted.
	echo "Local folder ollama for models is: /var/lib/docker/volumes/ollama/"
	echo "Will install ollama for GPU..."
	sleep 4
	# Creating alias for command: docker exec -it ollama
	hostip=`hostname -I | awk '{print $1}'`
	echo "alias ollama='docker exec -it ollama ollama'" >> /home/$USER/.bashrc
	echo "docker start ollama"                          >> /home/$USER/.bashrc
	echo "echo 'Ollama docker started at port 11434'"   >> /home/$USER/.bashrc
	echo "echo 'Access as: http://$hostip:11434'"       >> /home/$USER/.bashrc
	#docker run -d --gpus=all -v /home/$USER/ollama:/root/.ollama -p 11434:11434 --name ollama ollama/ollama
	# network host would be local mashine
	
    # Update ollama docker in future
	echo '#!/bin/bash'                                  > /home/$USER/update_ollama.sh
	echo " "                                           >> /home/$USER/update_ollama.sh
	echo "docker pull ollama/ollama:latest"            >> /home/$USER/update_ollama.sh
	echo "docker stop ollama"                          >> /home/$USER/update_ollama.sh
	echo "docker rm ollama"                            >> /home/$USER/update_ollama.sh
    echo "docker run -d --gpus=all -v ollama:/root/.ollama -p 11434:11434 --network host --name ollama ollama/ollama"      >> /home/$USER/update_ollama.sh
    echo "echo '  '   "                                >> /home/$USER/update_ollama.sh                                     
	echo "echo 'Done...'"                              >> /home/$USER/update_ollama.sh  

	# Install ollama
	docker run -d --gpus=all -v ollama:/root/.ollama -p 11434:11434 --network host --name ollama ollama/ollama
	sleep 2
	echo "ollama_installed.txt" > ollama_installed.txt
	chmod +x /home/$USER/*.sh
	cd /home/$USER/Documents
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/misc/Types_of_LLMs.pdf

	LINE="  11. Ollama Installed"
	if ! grep -qF "$LINE" "$FILE"; then
		echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
fi	


##########################
### Download some minimum ollama models
##########################

echo " "
echo " "
if [ ! -f /home/$USER/models_installed.txt ]; then
	echo "------------"   
	echo " Downloading ollama models"
	echo " Takes time.. Relax..."
	echo "------------"
	cd /home/$USER/
	# Start ollama docker in future
	docker start ollama 
	echo "1. Pulling bge-m3"
	docker exec -it ollama ollama pull bge-m3
	echo "2. Pulling llama3.2"
	docker exec -it ollama ollama pull llama3.2:latest
	echo "3. Pulling mistral-nemo:latest"
	docker exec -it ollama ollama pull mistral-nemo:latest
	echo "4. Pulling qwen3.5:0.8b"
	docker exec -it ollama ollama pull qwen3.5:0.8b
	echo "5. Pulling nomic-embed-text"
	docker exec -it ollama ollama pull nomic-embed-text
	echo "6. Pulling llama3.2:1b"
	docker exec -it ollama ollama pull llama3.2:1b
	echo "7. Pulling deepseek-r1:1.5b"
	docker exec -it ollama ollama pull deepseek-r1:1.5b
	echo "8. Pulling qllama/bge-small-en-v1.5"
	docker exec -it ollama ollama pull qllama/bge-small-en-v1.5
	echo "9. Pulling phi4-mini:3.8b"
	docker exec -it ollama ollama pull phi4-mini:3.8b
	echo "10. Pulling qwen2.5:1.5b"
	docker exec -it ollama ollama pull qwen2.5:1.5b
	echo "11. Pulling qwen2.5:latest"
	docker exec -it ollama ollama pull qwen2.5:latest
	echo "12. Pulling qwen-embedding:0.6b"
	docker exec -it ollama ollama pull qwen3-embedding:0.6b
	echo "13. Pulling gemma3:270m"
	docker exec -it ollama ollama pull gemma3:270m
	echo "14. Pulling granite4:350m"
	docker exec -it ollama ollama pull granite4:350m
	echo "15. Pulling llama2:text"
	docker exec -it ollama ollama pull llama2:text
	echo "16. Pulling alibayram/smollm3"
	docker exec -it ollama ollama pull alibayram/smollm3
	echo "17. Pulling smollm2"
	docker exec -it ollama ollama pull smollm2
	echo "18. Pulling granite4.1:3b"
	docker exec -it ollama ollama pull granite4.1:3b
	echo "19. Pulling mistral:latest"
	docker exec -it ollama ollama pull mistral:latest
	echo "20. Pulling granite-embedding"
	docker exec -it ollama ollama pull granite-embedding
	echo " "
	echo " "
	#ollama list
	echo "ollama models installed" > /home/$USER/models_installed.txt
	sleep 2

	LINE="  12. Ollama models Downloaded"
	if ! grep -qF "$LINE" "$FILE"; then
		echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
fi



#####################3
# flowise docker
# https://docs.flowiseai.com/getting-started#docker-compose
######################

echo " "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/flowise_installed.txt ]; then
	echo "------------"   
	cd /home/$USER/
	#####################3
	# flowise docker
	# Ref: https://docs.flowiseai.com/getting-started#docker-compose
	######################
	cd /home/$USER/
	# Install Flowise through docker"
	# Ref: https://docs.flowiseai.com/getting-started
	echo "   "
	echo "-------"      
	echo "Installing flowise docker. Takes a LOTS OF TIME..especially at [6/6] point..."    
	echo "So go and have a cum of coffee.."
	echo "-------"      
	sleep 4
	# Start script
	echo '#!/bin/bash'                                         >  /home/$USER/start_flowise.sh
	echo " "                                                   >> /home/$USER/start_flowise.sh
	echo "cd ~/"                                               >> /home/$USER/start_flowise.sh
	echo "echo 'Flowise port 3000 onstarting'"                 >> /home/$USER/start_flowise.sh
	echo "echo 'Access flowise as: http://localhost:3000'"     >> /home/$USER/start_flowise.sh
	echo " "                                                   >> /home/$USER/start_flowise.sh
	echo "echo '======='"                                      >> /home/$USER/start_flowise.sh
	echo "echo 'To reset flowise password, STOP flowise and then issue the command:'"   >> /home/$USER/start_flowise.sh
	echo "echo '              sudo rm -rf .flowise/'"          >> /home/$USER/start_flowise.sh
	echo "echo '  OR:            ./reset_flowise.sh'"          >> /home/$USER/start_flowise.sh
	echo "echo '======='"                                      >> /home/$USER/start_flowise.sh
	echo "echo '==**====**====='"                                      >> /home/$USER/start_flowise.sh
	echo "echo 'For uniformity, keep userid and passwd as follows:'"   >> /home/$USER/start_flowise.sh
	echo "echo '   Adm name:   ashok'"             >> /home/$USER/start_flowise.sh
	echo "echo '   userid:     ashok@fsm.ac.in'"   >> /home/$USER/start_flowise.sh
	echo "echo '   password:   Ashok@12345'"       >> /home/$USER/start_flowise.sh
	echo "echo '==**====**====='"                                      >> /home/$USER/start_flowise.sh
	echo " "                                                   >> /home/$USER/start_flowise.sh
	echo "cd /home/$USER"                                      >> /home/$USER/start_flowise.sh
	echo "docker start flowise"                                >> /home/$USER/start_flowise.sh
	echo "sleep 3"                                             >> /home/$USER/start_flowise.sh
	echo "netstat -aunt | grep 3000"                           >> /home/$USER/start_flowise.sh
	# Reset flowise password
	echo '#!/bin/bash'                                         >  /home/$USER/reset_flowise.sh
	echo " "                                                   >> /home/$USER/reset_flowise.sh
	echo "echo '===Stopping flowise===='"                      >> /home/$USER/reset_flowise.sh
	echo "cd /home/$USER"                                      >> /home/$USER/reset_flowise.sh
	echo "docker stop flowise"                                 >> /home/$USER/reset_flowise.sh
	echo "cd /home/$USER"                                      >> /home/$USER/reset_flowise.sh
	echo "sudo rm -rf .flowise/"                               >> /home/$USER/reset_flowise.sh
	echo "echo '===Restarting flowise===='"                    >> /home/$USER/reset_flowise.sh
	echo " "                                                   >> /home/$USER/reset_flowise.sh
	echo "cd /home/$USER"                                      >> /home/$USER/reset_flowise.sh
	echo "docker start flowise"                                >> /home/$USER/reset_flowise.sh
	echo "sleep 3"                                             >> /home/$USER/reset_flowise.sh
	echo "netstat -aunt | grep 3000"                           >> /home/$USER/reset_flowise.sh
	echo "echo '==**====**====='"                              >> /home/$USER/reset_flowise.sh
	echo "echo 'For uniformity, keep userid and passwd as follows:'"   >> /home/$USER/reset_flowise.sh
	echo "echo '   Adm name:   ashok'"                          >> /home/$USER/reset_flowise.sh
	echo "echo '   userid:     ashok@fsm.ac.in'"                >> /home/$USER/reset_flowise.sh
	echo "echo '   password:   Ashok@12345'"                    >> /home/$USER/reset_flowise.sh
	echo "echo '==**====**====='"                               >> /home/$USER/reset_flowise.sh
	# logs script
	echo '#!/bin/bash'                                         >  /home/$USER/logs_flowise.sh
	echo " "                                                   >> /home/$USER/logs_flowise.sh
	echo "cd /home/$USER/"                                     >> /home/$USER/logs_flowise.sh
	#echo "echo 'Flowise version is:'"                          >> /home/$USER/logs_flowise.sh
	#echo "docker logs flowise | grep start:default | head -1 | awk '{print \$2}'"  >> /home/$USER/logs_flowise.sh
	#echo "sleep 4"                                             >> /home/$USER/logs_flowise.sh
	echo "docker logs docker-flowise-1"                         >> /home/$USER/logs_flowise.sh
	# Stop script
	echo '#!/bin/bash'                                        >  /home/$USER/stop_docker_flowise.sh
	echo " "                                                  >> /home/$USER/stop_docker_flowise.sh
	echo "cd /home/$USER/"                                    >> /home/$USER/stop_docker_flowise.sh
	echo "echo 'Flowise Stopping'"                            >> /home/$USER/stop_docker_flowise.sh
	echo "cd /home/$USER"                                     >> /home/$USER/stop_docker_flowise.sh
	echo "docker stop flowise"                                >> /home/$USER/stop_docker_flowise.sh
	echo "netstat -aunt | grep 3000"                           >> /home/$USER/stop_docker_flowise.sh
	sleep 4
	cd ~/
	FDIR="/home/$USER/Flowise"
	if [ -d "$FDIR" ]; then
		rm -rf /home/$USER/Flowise
	fi	   
	git clone https://github.com/FlowiseAI/Flowise.git
	cd Flowise/
	echo $password | sudo -S  docker build --no-cache -t flowise .
	
	# The '--network host' option removes network isolation between the container and
	#   the Docker host machine, meaning the container directly shares the host's networking stack
	# The container operates as if it were a process running directly on the host machine,
	#   using the host's IP address and network interfaces.  
	echo $password | sudo -S  docker run -d --name flowise -p 3000:3000 --network host flowise
	#      docker run -d --name flowise -p 3000:3000 --network host flowise
	#cd /home/$USER/Flowise/docker
	#cp .env.example .env
	#docker compose up -d
	cd /home/$USER/
	echo "In future to start/stop containers, proceed, as:"
	echo "            cd /home/$USER/Flowise"                  
	echo "            docker start docker-flowise-1"                    
	echo "            docker stop docker-flowise-1"                     
	echo " Also, check all containers available, as:"
	echo "             docker ps -a "     
	#ln -sT /home/$USER/start_flowise.sh start_flowise.sh
	ln -sT /home/$USER/stop_docker_flowise.sh /home/$USER/stop_flowise.sh
	mkdir -p /home/$USER/Documents/flowise
	cd /home/$USER/Documents/flowise
	# For .pdf file, add '?raw=true' to URL
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/flowise/DesignChatflowsWithFlowise.pdf?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/huggingface/huggingfaceAcessToken.pdf?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/huggingface/huggingface_datasets.pdf?raw-true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/flowise/ExportDocumentStoreVectorStoreAndChatflow.pdf?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/flowise/RAGandToolAgent.pdf?raw=true
	wget -c https://github.com/harnalashok/LLMs/blob/main/install_ai_tools/flowise/huggingfaceAcessToken.pdf?raw=true
	cd /home/$USER
	mkdir -p /home/$USER/Documents/flowise/data/text_files
	cd       /home/$USER/Documents/flowise/data/text_files
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l1_quantum.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l2_religion.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l3_law.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l4_psychology.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l5_law.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l6_quantum.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l7_law.txt
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/flowise_models/chatflows/data/txt_Files/l8_religion.txt
	cd /home/$USER
	echo "flowise installed" > /home/$USER/flowise_installed.txt
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh
	echo "n8n and flowise installed" > /home/$USER/n8mandflowise_installed.txt
	bash reset_flowise.sh
	bash start_n8n.sh
	echo "  "
	echo "  "
	echo "n8n started?"
	netstat -aunt | grep 5678
	echo "flowise started?"
	netstat -aunt | grep 3000
	echo "===="
	sleep 8
	bash stop_flowise.sh
	sleep 2
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh

	LINE="  13. Flowise Installed"
	if ! grep -qF "$LINE" "$FILE"; then
		echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
	echo "Flowise docker already installed"
 fi


#################
# langchain & langraph
#################
echo " "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/langchain_installed.txt ]; then
    echo " "
    echo " "
	echo "------------"  
	echo "Installing langchain & langgraph"
	echo "-------------"

	# Activate python environment at 'langchain'
	#  for installing langchain and llama-index
	##############
	# Create python virtual env
	##############
	rm -rf /home/$USER/langchain
	rm activate_langchain_venv.sh
	if ! command -v python3.12 >/dev/null 2>&1; then
	    echo $password | sudo -S apt update
	    echo $password | sudo -S apt install -y software-properties-common
	    echo $password | sudo -S add-apt-repository -y ppa:deadsnakes/ppa
	    echo $password | sudo -S apt update
	    echo $password | sudo -S apt install -y python3.12 python3.12-venv python3.12-dev
   fi
	python3.12 -m venv /home/$USER/langchain
	source /home/$USER/langchain/bin/activate
	# 1.6 Essentials software
	pip install --upgrade pip
	pip install spyder numpy scipy pandas matplotlib sympy cython
	pip install jupyterlab
	pip install ipython
	pip install notebook
	pip install streamlit
	# To connect to postgresql
	pip install psycopg2
	# Required for spyder:
	echo $password | sudo -S apt install pyqt5-dev-tools -y
	# Huggingface and llama.cpp related
	pip install huggingface_hub

	# Create script to activate 'langchain' env
	echo "echo 'To activate langchain+llamaIndex virtual envs, activate as:' "  > /home/$USER/activate_langchain_venv.sh
	echo "echo '         source /home/$USER/langchain/bin/activate' "          >>  /home/$USER/activate_langchain_venv.sh
	echo "echo 'Or, as:  . activate_langchain_venv.sh' "                        >>  /home/$USER/activate_langchain_venv.sh
	echo "echo '(Note the change in prompt after activating)' "                >>  /home/$USER/activate_langchain_venv.sh
	echo "echo '(To deactivate, just enter the command: deactivate)' "         >>  /home/$USER/activate_langchain_venv.sh
	echo "source /home/$USER/langchain/bin/activate"                           >>  /home/$USER/activate_langchain_venv.sh
	echo "cd /home/$USER/lprojects"                                            >>  /home/$USER/activate_langchain_venv.sh
	
	chmod +x /home/$USER/*.sh
	sleep 2
	cp /home/$USER/activate_langchain_venv.sh  /home/$USER/start/activate_langchain_venv.sh
	cp /home/$USER/activate_langchain_venv.sh  /home/$USER/stop/activate_langchain_venv.sh
	source /home/$USER/langchain/bin/activate
	pip install langchain
	pip install langchain-openai
	pip install langchain-community
	pip install langchain-experimental
	pip install langgraph
	pip install "langserve[all]"
	pip install langchain-cli
	pip install llama-index llama-index-experimental pandas
	#################
	# llamaindex
	# To be installed ONLY in langchain virtual env
	#################
	# 1.0 LLamaindex install
	# Mostly openai related
	echo "Installing llama-index"
	echo "  "
	pip install llama-index
	# 1,1 Ollama, huggingface and localai (openailike) oriented
	pip install --upgrade transformers
	pip install llama-index-core llama-index-readers-file llama-index-llms-ollama llama-index-embeddings-ollama llama-index-embeddings-huggingface llama-index-llms-openai-like llama-index-vector-stores-faiss 
	pip install llama-index-readers-file llama-index-embeddings-fastembed
	# Needed inspite of code repeated above
	pip install --upgrade transformers
	# 1.2 Vector stores
	pip install faiss-cpu
	pip install qdrant-client llama-index-vector-stores-chroma 
	pip install llama-index-vector-stores-qdrant fastembed
	# 1.3 Web access site
	pip install tavily-python
	# 1.4 Yahoo finance data
	pip install yfinance
	# 1.5 For groq, together, mistralAI access
	pip install llama-index-llms-groq
	pip install llama-index-llms-together
	pip install llama-index-llms-mistralai
	pip install  llama-index-experimental
	pip install llama-index-vector-stores-qdrant
    pip install llama-index-graph-stores-neo4j
	pip install polars
	pip install pyvis
	echo "langchain_installed.txt" > /home/$USER/langchain_installed.txt
	chmod +x /home/$USER/*.sh
	chmod +x /home/$USER/start/*.sh
	chmod +x /home/$USER/stop/*.sh

	LINE="  14. langchain and langgraph Installed"
	if ! grep -qF "$LINE" "$FILE"; then
		echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
fi	


#############
# Install llamaindex folder of examples
# Installs the folder from github: LLM/llamaindex
############

#  Download github folder 'llamaindex' using command line
#  Can copy and paste all at once:
cd /home/$USER
if [ ! -f /home/$USER/llamaindexExamples_installed.txt ]; then
	cd ~/   
	echo "  "
	echo "   "
	echo "Installing llamaindexExamples"
	sleep 3
	rm -rf /home/$USER/Documents/llamaindex
	rm -rf /home/$USER/Documents/llamaindexExamples
	mkdir -p /home/$USER/Documents/llamaindexExamples
	cd /home/$USER/Documents/llamaindexExamples
	git init
	git remote add origin https://github.com/harnalashok/LLMs.git
	git sparse-checkout init --cone
	git sparse-checkout set llamaindex
	git pull origin main
	find . -maxdepth 1 ! -name "llamaindex" ! -name "." ! -name ".." -delete
	cd /home/$USER/Documents
	mkdir llamaindex
	cd llamaindex
	mv /home/$USER/Documents/llamaindexExamples/llamaindex/* .
	rm -rf /home/$USER/Documents/llamaindexExamples
	cd /home/$USER
	echo "Populating lprojects"
	rm -rf /home/$USER/lprojects
	mkdir /home/$USER/lprojects
	mkdir /home/$USER/lprojects/txt_files
	mkdir /home/$USER/lprojects/md_files
	mkdir /home/$USER/lprojects/md_files1
	mkdir /home/$USER/lprojects/pg
	mkdir /home/$USER/lprojects/pdf
	mkdir /home/$USER/lprojects/csv
	mkdir /home/$USER/lprojects/md_files_sample

	cp /home/$USER/Documents/llamaindex/data/*.pdf                   /home/$USER/lprojects/pdf
	cp /home/$USER/Documents/llamaindex/data/*.csv                   /home/$USER/lprojects/csv
	cp -r /home/$USER/Documents/llamaindex/revised14042026/txt_files/*  /home/$USER/lprojects/txt_files/
	cp /home/$USER/Documents/llamaindex/revised14042026/*            /home/$USER/lprojects/
	cp /home/$USER/Documents/llamaindex/data/customers-100.csv	     /home/$USER/lprojects/
	cp /home/$USER/Documents/llamaindex/data/md_files/*.md           /home/$USER/lprojects/md_files/
	cp /home/$USER/Documents/llamaindex/postgresql/*.md              /home/$USER/lprojects/md_files1/
	cp /home/$USER/Documents/llamaindex/postgresql/*.ipynb           /home/$USER/lprojects/pg
	cp /home/$USER/Documents/llamaindex/postgresql_SQL/*.py          /home/$USER/lprojects/pg 
	cd /home/$USER/lprojects/md_files/
	cp SCorder1.md  Scorder2.md  SCorder4.md                         /home/$USER/lprojects/md_files_sample/
	cd /home/$USER
	#rm -rf /home/$USER/lprojects
	#mkdir -p /home/$USER/lprojects/md_files
	#cp /home/$USER/Documents/llamaindex/revised14042026/*.pdf    /home/$USER/lprojects
	#cp /home/$USER/Documents/llamaindex/revised14042026/*.csv    /home/$USER/lprojects
	#cp /home/$USER/Documents/llamaindex/revised14042026/*.ipynb  /home/$USER/lprojects
	#cp /home/$USER/Documents/llamaindex/data/md_files/*.md       /home/$USER/lprojects/md_files
	echo "llamaindexExamples_installed.txt" > /home/$USER/llamaindexExamples_installed.txt
else
	echo "  "
fi	


#############
# Install n8nModels folder of examples
# Installs the folder from github: LLM/n8nModels
############

#  Download github folder 'n8nModels' using command line
#  Can copy and paste all at once:
cd /home/$USER
if [ ! -f /home/$USER/n8nExamples_installed.txt ]; then
	cd ~/   
	echo "  "
	echo "   "
	echo "---------   "
	echo "Installing n8n Models"
	echo "---------   "
	sleep 3
	rm -rf /home/$USER/Documents/n8nExamples
	mkdir -p /home/$USER/Documents/n8nExamples
	cd /home/$USER/Documents/n8nExamples
	git init
	git remote add origin https://github.com/harnalashok/LLMs.git
	git sparse-checkout init --cone
	git sparse-checkout set n8nModels
	git pull origin main
	find . -maxdepth 1 ! -name "n8nModels" ! -name "." ! -name ".." -delete
	cd /home/$USER/Documents
	mkdir n8nModels
	cd n8nModels
	mv /home/$USER/Documents/n8nExamples/n8nModels/* .
	rm -rf /home/$USER/Documents/n8nExamples
	cd /home/$USER
	echo "n8nExamples_installed.txt" > /home/$USER/n8nExamples_installed.txt
else
	echo "  "
fi	

#############
# Install llamaindex folder of examples
# Installs the folder from github: LLM/llamaindex
############
#  Download github folder 'llamaindex' using command line
#  Can copy and paste all at once:
cd /home/$USER
if [ ! -f /home/$USER/llamaindexExamples_installed.txt ]; then
	cd ~/  
	echo "  "
	echo "   "
	echo "Installing llamaindex examples"
	sleep 3
	rm -rf /home/$USER/Documents/llamaindexExamples
	mkdir -p /home/$USER/Documents/llamaindexExamples
	cd /home/$USER/Documents/llamaindexExamples
	git init
	git remote add origin https://github.com/harnalashok/LLMs.git
	git sparse-checkout init --cone
	git sparse-checkout set llamaindex
	git pull origin main
	find . -maxdepth 1 ! -name "llamaindex" ! -name "." ! -name ".." -delete
	cd /home/$USER/Documents
	rm -rf /home/$USER/Documents/llamaindex
	mkdir  /home/$USER/Documents/llamaindex
	cd /home/$USER/Documents/llamaindex
	mv /home/$USER/Documents/llamaindexExamples/llamaindex/* .
	rm -rf /home/$USER/Documents/llamaindexExamples

	echo "Populating lprojects"
	cd /home/$USER
	
	rm -rf /home/$USER/lprojects
	mkdir /home/$USER/lprojects
	mkdir /home/$USER/lprojects/txt_files
	mkdir /home/$USER/lprojects/md_files
	mkdir /home/$USER/lprojects/md_files1
	mkdir /home/$USER/lprojects/pg
	mkdir /home/$USER/lprojects/pdf
	mkdir /home/$USER/lprojects/csv

	cp /home/$USER/Documents/llamaindex/data/*.pdf                   /home/$USER/lprojects/pdf
	cp /home/$USER/Documents/llamaindex/data/*.csv                   /home/$USER/lprojects/csv
	cp -r /home/$USER/Documents/llamaindex/revised14042026/txt_files/*  /home/$USER/lprojects/txt_files/
	cp /home/$USER/Documents/llamaindex/revised14042026/*            /home/$USER/lprojects/
	cp /home/$USER/Documents/llamaindex/data/customers-100.csv	     /home/$USER/lprojects/
	cp /home/$USER/Documents/llamaindex/data/md_files/*.md           /home/$USER/lprojects/md_files/
	cp /home/$USER/Documents/llamaindex/postgresql/*.md              /home/$USER/lprojects/md_files1/
	cp /home/$USER/Documents/llamaindex/postgresql/*.ipynb           /home/$USER/lprojects/pg
	cp /home/$USER/Documents/llamaindex/postgresql_SQL/*.py          /home/$USER/lprojects/pg 

	echo "llamaindexExamples_installed.txt" > /home/$USER/llamaindexExamples_installed.txt
else
	echo "  "
fi 


#############
# Install flowise_models folder of examples
# Installs the folder from github: LLM/flowise_models
############

#  Download github folder 'flowise_models' using command line
#  Can copy and paste all at once:
cd /home/$USER
if [ ! -f /home/$USER/flowiseModels_installed.txt ]; then
	cd ~/   
	echo "  "
	echo "   "
	echo "---------   "
	echo "Installing flowise Models"
	echo "---------   "
	sleep 3
	rm -rf /home/$USER/Documents/flowiseExamples
	mkdir -p /home/$USER/Documents/flowiseExamples
	cd /home/$USER/Documents/flowiseExamples
	git init
	git remote add origin https://github.com/harnalashok/LLMs.git
	git sparse-checkout init --cone
	git sparse-checkout set flowise_models
	git pull origin main
	find . -maxdepth 1 ! -name "flowise_models" ! -name "." ! -name ".." -delete
	cd /home/$USER/Documents
	mkdir flowise_models
	cd flowise_models
	mv /home/$USER/Documents/flowiseExamples/flowise_models/* .
	rm -rf /home/$USER/Documents/flowiseExamples
	cd /home/$USER
	echo "flowiseModels_installed.txt" > /home/$USER/flowiseModels_installed.txt
else
	echo "  "
fi	


#############
# Install crewaiModels folder of examples
# Installs the folder from github: LLM/crewaiModels
############

#  Download github folder 'crewaiModels' using command line
#  Can copy and paste all at once.
#  Creates folder Documents/crewaiModels/
cd /home/$USER
if [ ! -f /home/$USER/crewaiExamples_installed.txt ]; then
	cd ~/   
	echo "  "
	echo "   "
	echo "Installing crewai Models"
	sleep 3
	
	# Delete any folders left from previous copying
	rm -rf /home/$USER/Documents/crewaiModels
	rm -rf /home/$USER/Documents/crewaiExamples
    
	# We download files from git to 'Documents/crewaiExamples/crewaiModels'
	echo "Downloading files"
	mkdir -p /home/$USER/Documents/crewaiExamples
	cd /home/$USER/Documents/crewaiExamples
	git init
	git remote add origin https://github.com/harnalashok/LLMs.git
	git sparse-checkout init --cone
	git sparse-checkout set crewaiModels
	git pull origin main
	find . -maxdepth 1 ! -name "crewaiModels" ! -name "." ! -name ".." -delete

    # Create another crewaiModels folder but this time here 'Documents/crewaiModels'
	# And move files from 'Documents/crewaiExamples/crewaiModels' to 'Documents/crewaiModels'
	cd /home/$USER/Documents
	mkdir crewaiModels
	cd crewaiModels
	mv /home/$USER/Documents/crewaiExamples/crewaiModels/* .
	rm -rf /home/$USER/Documents/crewaiExamples

	# Next copy from 'Documents/crewaiModels' to crewai_pjt
	cd /home/$USER
	\cp -r /home/$USER/Documents/crewaiModels/. /home/$USER/crewai_pjt

    # mcp servers
	mkdir /home/$USER/crewai_pjt/servers
	cp 	  /home/$USER/crewai_pjt/mcp_servers/'maths_stdio server'/maths_stdio_server.py     /home/$USER/crewai_pjt/servers/
    cp 	  /home/$USER/crewai_pjt/mcp_servers/'maths_stdio server'/maths_stdio_client.py     /home/$USER/crewai_pjt/
	#     Job data
	mkdir /home/$USER/crewai_pjt/job_data
	cp    /home/$USER/crewai_pjt/Exercises/jobs.csv  /home/$USER/crewai_pjt/job_data
	cp    /home/$USER/crewai_pjt/Exercises/cv.md     /home/$USER/crewai_pjt/job_data
	
    mkdir -p /home/$USER/crewai_pjt/job_data_more/jobs
	mkdir -p /home/$USER/crewai_pjt/job_data_more/cv
	cd       /home/$USER/crewai_pjt/job_data_more/jobs
	wget -Nc https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/crewaiModels/Exercises/job_data_more/jobs.csv
	cd      /home/$USER/crewai_pjt/job_data_more/cv
	wget -Nc https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/crewaiModels/Exercises/job_data_more/tanvi_cv.md
	wget -Nc https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/crewaiModels/Exercises/job_data_more/yash_cv.md
	cd  ~/


	
	wsl.exe --shutdown
else
	echo "  "
fi	




echo "   "
echo "---------   "
echo "Testing what all is installed"
echo "---------   "
echo "   "
bash test_laptop_gpu.sh
echo "    "
echo "   "
echo "     "
echo "=========="
cd /home/$USER
echo "You can stop here. Press ctrl+c to terminate"
read response
exit 1
echo "   "
echo "==========="
echo "Are you sure you want to proceed and install EXTRA software. Else click ctrl+c to terminate now" 
sleep 50

###############33
##### END ###########
################


###############
# Google Antigravity install for WSL
# Ref: https://medium.com/google-cloud/working-with-google-antigravity-in-wsl-944c96c949f3
# 1. Install first in Windows from:
#     https://antigravity.google/download
# 2. PRess ctrl+shift+p and select WSL: Connect to WSL
# 3. Select a folder in WSL, say, /home/$USER/Documents 
# 
################
echo "    "
echo "     "
echo "#######3 AntiGravity on WSL ###########" 					> /home/$USER/start_antigravity.sh
echo "To install antigravity on WSL, follow these steps"        >> /home/$USER/start_antigravity.sh
echo "1. Install antigravity first in Windows"					>> /home/$USER/start_antigravity.sh
echo "2. Press ctrl+shift+p and select WSL: Connect to WSL"		>> /home/$USER/start_antigravity.sh
echo "3. Select a folder in WSL, say, /home/$USER/Documents"	>> /home/$USER/start_antigravity.sh
echo "DONE"														>> /home/$USER/start_antigravity.sh
echo "Refer: Medium article:"									>> /home/$USER/start_antigravity.sh
echo "https://medium.com/google-cloud/working-with-google-antigravity-in-wsl-944c96c949f3"		>> /home/$USER/start_antigravity.sh
echo "========="												>> /home/$USER/start_antigravity.sh
echo "    "
echo "     "
echo "#######3 AntiGravity on WSL ###########" 					
echo "To install antigravity on WSL, follow these steps"        
echo "1. Install antigravity first in Windows"					
echo "2. Press ctrl+shift+p and select WSL: Connect to WSL"		
echo "3. Select a folder in WSL, say, /home/$USER/Documents"	
echo "DONE"														
echo "Refer: Medium article:"									
echo "https://medium.com/google-cloud/working-with-google-antigravity-in-wsl-944c96c949f3"		
echo "    "
echo "===File ./start_antigravity.sh======"		
echo  "     "
sleep 5



##############
# Create python virtual env
# source /home/$USER/venv/bin/activate
##############

if [ ! -f /home/$USER/venv_installed.txt ]; then
    cd /home/$USER
    echo " "
    echo " "
    echo "------------"        
	# Clear earlier directory, if it exists
	python3 -m venv --clear /home/$USER/venv
	source /home/$USER/venv/bin/activate
	# 1.6 Essentials software
	pip install --upgrade pip
	pip install spyder numpy scipy pandas matplotlib sympy cython
	pip install jupyterlab
	pip install ipython
	pip install notebook
	pip install streamlit
	echo "venv_installed.txt" > /home/$USER/venv_installed.txt
	# Required for spyder:
	sudo apt install pyqt5-dev-tools -y
	echo "####"
	sudo apt install pyqt5-dev-tools -y
	echo "Install pdfminer to extract text from pdf"
	# Ref: https://github.com/pdfminer/pdfminer.six
	pip install pdfminer.six
	# To connect to postgresql
	pip install psycopg2
	echo "####"
	echo "Install pymupdf4llm to extract text/json"
	# Ref: https://github.com/pymupdf/pymupdf4llm
	pip install pymupdf4llm pymupdf4llm[layout]
	mkdir -p /home/$USER/Documents/samples/in
	mkdir -p /home/$USER/Documents/samples/out
	cd /home/$USER/Documents/samples
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/convert_pdf_to_text.py
	cd /home/$USER
	echo "####"
	# Download file that creates a fresh python enviroemnet
	wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/quick_flowise_ollama/venv/create_python_venv.sh -P /home/$USER
	chmod +x *.sh   
	# Huggingface and  related
	#pip install huggingface_hub
	# cu124: is as per cuda version. Get cuda version from nvidia-smi
	#pip install transformers torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124
	#pip install huggingface_hub

	# Create script to activate 'venv' env
	echo '#!/bin/bash'                                                        | tee   /home/$USER/activate_venv.sh
	echo "echo 'Execute this file as: source activate_venv.sh' "              | tee -a  /home/$USER/activate_venv.sh
	echo "echo 'To use or install any python package, first activate python venv as:' "        | tee -a  /home/$USER/activate_venv.sh
	echo "echo '         source /home/$USER/venv/bin/activate' "               | tee -a  /home/$USER/activate_venv.sh
	echo "echo 'OR, as:  .  /home/$USER/venv/bin/activate' "                   | tee -a  /home/$USER/activate_venv.sh
	echo "echo '(Note the change in prompt after activating)' "                | tee -a  /home/$USER/activate_venv.sh
	echo "echo '(To deactivate, just enter the command: deactivate)' "         | tee -a  /home/$USER/activate_venv.sh
	echo "source /home/$USER/venv/bin/activate"                                | tee -a  /home/$USER/activate_venv.sh
	chmod +x /home/$USER/*.sh
	sleep 2
	cp /home/$USER/activate_venv.sh  /home/$USER/start/activate_venv.sh
	cp /home/$USER/activate_venv.sh  /home/$USER/stop/activate_venv.sh
	LINE="  5. Python virtual env created"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
else
    LINE="  5. Python virtual env created"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi	
fi   



echo "    "
echo "     "
echo "=========="
cd /home/$USER
echo "You can stop here. Click ctrl+c to terminate"
read response
echo "==========="
sleep 20



##################3
# crawl4AI
# https://github.com/unclecode/crawl4ai
###################


if [ ! -f /home/$USER/webscrapper_installed.txt ]; then
   # Clear earlier directory, if it exists
   # -m venv: Run the built-in venv module to create isolated environments.
   # --clear: Delete the contents of the target directory if it already exists
   # /home/$USER/crawl4ai: The destination path so the environment will be located in
   #                     a folder named venv inside your home directory.
	python3 -m venv --clear /home/$USER/crawl4ai
	source /home/$USER/crawl4ai/bin/activate
	# 1.6 Essentials software
	pip install --upgrade pip
	pip install spyder numpy scipy pandas matplotlib sympy cython
	pip install jupyterlab
	pip install -U wheel
	pip install ipython
	pip install notebook
	pip install -U streamlit
	pip install --upgrade setuptools
	echo "webscrapper_installed.txt" > /home/$USER/webscrapper_installed.txt
	# Required for spyder:
	sudo apt install pyqt5-dev-tools -y
	sudo apt install tesseract-ocr-all -y
	echo "Install pdfminer to extract text from pdf"
	# Ref: https://github.com/pdfminer/pdfminer.six
	pip install pdfminer.six
	# To connect to postgresql
	pip install psycopg2
	echo "####"
	echo "Install pymupdf4llm to extract text/json"
	# Ref: https://github.com/pymupdf/pymupdf4llm
	pip install pymupdf4llm pymupdf4llm[layout]
	sleep 2
	# Install the crew4AI
    pip install -U crawl4ai
	sleep 2
	playwright install
	sleep 2
	python -m playwright install --with-deps chromium
	sleep 3
	crawl4ai-setup
	crawl4ai-doctor
	# Create script to activate 'crawl4ai' env
	echo '#!/bin/bash'                                                            | tee   /home/$USER/activate_crawl4ai.sh
	echo "echo 'Execute this file as: source activate_crawl4ai.sh' "              | tee -a  /home/$USER/activate_crawl4ai.sh
	echo "echo 'To use or install any python package, first activate python crawl4ai as:' "        | tee -a  /home/$USER/activate_crawl4ai.sh
	echo "echo 'source /home/$USER/crawl4ai/bin/activate' "                       | tee -a  /home/$USER/activate_crawl4ai.sh
	echo "echo '(Note the change in prompt after activating)' "                   | tee -a  /home/$USER/activate_crawl4ai.sh
	echo "echo '(To deactivate, just enter the command: deactivate)' "            | tee -a  /home/$USER/activate_crawl4ai.sh
	echo "source /home/$USER/crawl4ai/bin/activate"                               | tee -a  /home/$USER/activate_crawl4ai.sh
	#
	# Pull and run the latest release
    docker pull unclecode/crawl4ai:latest
    docker run -d -p 11235:11235 --name crawl4ai --shm-size=1g unclecode/crawl4ai:latest
	docker update --restart=no $(docker ps -a -q)
	echo '#!/bin/bash'                                         >  /home/$USER/start_crawl4ai.sh
    echo " "                                                   >> /home/$USER/start_crawl4ai.sh
    echo "cd ~/"                                               >> /home/$USER/start_crawl4ai.sh
    echo "echo 'crawl4ai port 11235 onstarting'"                 >> /home/$USER/start_crawl4ai.sh
    echo "echo 'Access crawl4ai as: http://localhost:11235'"     >> /home/$USER/start_crawl4ai.sh
    echo " "                                                   >> /home/$USER/start_crawl4ai.sh
    echo " "                                                   >> /home/$USER/start_crawl4ai.sh
    echo "cd /home/$USER"                                      >> /home/$USER/start_crawl4ai.sh
    echo "docker start crawl4ai"                               >> /home/$USER/start_crawl4ai.sh
    echo "sleep 3"                                             >> /home/$USER/start_crawl4ai.sh
    echo "netstat -aunt | grep 11235"                           >> /home/$USER/start_crawl4ai.sh
    chmod +x *.sh
	sleep 2
	LINE="  14. crawl4ai installed"
	if ! grep -qF "$LINE" "$FILE"; then
	    echo "$LINE" >> "$FILE"
	fi
	sleep 2
	wsl.exe --shutdown
else
    echo "   "
fi



#####################
## langflow install
####################

echo " "
echo " "
echo "-----"
cd /home/$USER
if [ ! -f /home/$USER/langflow_installed.txt ]; then
    echo " "
    echo " "
	echo "------------"  
	echo "Shall I install langflow? [Y,n]"    
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
	    echo " "
	    echo " "
		# Install langflow
		echo " "                                      | tee -a /home/$USER/error.log
		echo "Installing langflow..takes time ."      | tee -a /home/$USER/error.log
		echo "------"                                 | tee -a /home/$USER/error.log
		echo " "                                      | tee -a /home/$USER/error.log
		sleep 2
		# Create default .venv environment in the current folder
		# Existing environment is first deleted
		uv venv
		# Install in the default environment ie .venv
		uv pip install langflow  2>> /home/$USER/error.log
		sleep 2
		echo "  "                                    | tee -a /home/$USER/error.log
		echo "  "                                    | tee -a /home/$USER/info.log
		echo "langflow installed"                    | tee -a /home/$USER/error.log
		echo "langflow installed"                    | tee -a /home/$USER/info.log
		# https://docs.langflow.org/configuration-cli
		echo "Ref: https://docs.langflow.org/configuration-cli"      | tee -a /home/$USER/info.log
		# 		
		echo '#!/bin/bash'                                         | tee    /home/$USER/start/start_uv_langflow.sh  
		echo " "                                                   | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "cd ~/"                                               | tee -a /home/$USER/start/start_uv_langflow.sh  
        echo "echo 'Run following command to get langflow CLI options:'"    | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo '        uv run langflow'"                               | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo 'Generate api-key, as: '"                                | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo '        uv run langflow api-key'"                       | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo 'Run langflow, as: '"                                     | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo '        uv run langflow run'"                           | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo '---------- '"                                           | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "  "                                                      		| tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo 'Langflow will be available at port 7860'"     		     | tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "echo 'deactivate venv with, deactivate, command'"    			| tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "source .venv/bin/activate"                           			| tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "uv run langflow run"                                 			| tee -a /home/$USER/start/start_uv_langflow.sh  
		echo "netstat -aunt | grep 7860"                           			| tee -a /home/$USER/start/start_uv_langflow.sh  
		ln -sT /home/$USER/start/start_uv_langflow.sh       /home/$USER/start_langflow.sh  
		chmod +x /home/$USER/start/*.sh
		echo "langflow_installed.txt" > /home/$USER/langflow_installed.txt
		sleep 2
		wsl.exe --shutdown
	else
		echo "langflow NOT installed"
	fi
fi	


##########################
### Install dify
# Ref: https://github.com/langgenius/dify?tab=readme-ov-file#quick-start
##########################
  
    echo " "
    echo " "
    echo "------------"   
    echo "Shall I install dify docker? [Y,n]"    # 
    read input
    input=${input:-Y}
    if [[ $input == "Y" || $input == "y" ]]; then
        cd /home/$USER/
        echo " "
        echo "======"                                             
        echo "Installing dify docker"
        echo "Access it at: http://localhost:8887/install"
        echo "======"                                              
        echo " "
        sleep 5
        cd /home/$USER
        git clone https://github.com/langgenius/dify.git
        cd /home/$USER/dify/docker
        cp .env.example .env
        sed -i 's/NGINX_PORT=80/NGINX_PORT=8887/' .env
        sed -i 's/EXPOSE_NGINX_PORT=80/EXPOSE_NGINX_PORT=8887/' .env
        sed -i 's/NGINX_SSL_PORT=443/NGINX_SSL_PORT=4443/' .env
        docker compose up -d
        # Start script
        echo '#!/bin/bash'                                          >  /home/$USER/start_dify.sh
        echo " "                                                   >> /home/$USER/start_dify.sh
        echo "echo '======'"                                       >> /home/$USER/start_dify.sh
        echo "echo 'dify port is 8887'"                            >> /home/$USER/start_dify.sh
        echo "echo 'Access it at: http://localhost:8887/install'"  >> /home/$USER/start_dify.sh
        echo "echo '======'"                                       >> /home/$USER/start_dify.sh
        echo "sleep 4"                                             >> /home/$USER/start_dify.sh
        echo "cd /home/$USER/dify/docker"                          >> /home/$USER/start_dify.sh
        echo "docker compose up -d"                                >> /home/$USER/start_dify.sh
        echo "netstat -aunt | grep 8887"                           >> /home/$USER/start_dify.sh
        # Stop script
        echo '#!/bin/bash'                                         >  /home/$USER/stop_dify.sh
        echo " "                                                  >> /home/$USER/stop_dify.sh
        echo "echo 'dify Stopping'"                               >> /home/$USER/stop_dify.sh
        echo "cd /home/$USER/dify/docker"                         >> /home/$USER/stop_dify.sh
        echo "docker compose stop"                                >> /home/$USER/stop_dify.sh
        sleep 4
		wsl.exe --shutdown
    else
        echo "dify not installed"
    fi




#########################
### Install mongodb and mongosh
# https://www.mongodb.com/docs/manual/tutorial/install-mongodb-on-ubuntu/
# Mongosh: https://www.mongodb.com/docs/mongodb-shell/install/
#########################

echo " "
echo " "
echo "------------"   
echo "Mongodb install depends upon your ubuntu version"
echo "Check (release or) version now:"
echo "========"
lsb_release -a
echo "========"
echo "Shall I install mongodb db for Ubuntu 22.04? [Y,n]"    # 
read input
input=${input:-Y}
if [[ $input == "Y" || $input == "y" ]]; then
    cd /home/$USER/
    sudo apt-get install gnupg curl
    curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | \
            sudo gpg -o /usr/share/keyrings/mongodb-server-8.0.gpg \
            --dearmor
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/8.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list
    sudo apt-get update
    sudo apt-get install -y mongodb-org
    sudo systemctl start mongod
    #On error
    #sudo systemctl daemon-reload
   # Mongosh
   echo "Will install mongosh"
   sleep 4
   wget -qO- https://www.mongodb.org/static/pgp/server-8.0.asc | sudo tee /etc/apt/trusted.gpg.d/server-8.0.asc
   sudo apt-get install gnupg
   wget -qO- https://www.mongodb.org/static/pgp/server-8.0.asc | sudo tee /etc/apt/trusted.gpg.d/server-8.0.asc
   echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/8.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list
   sudo apt-get update
   sudo apt-get install -y mongodb-mongosh
   mongosh --version
   netstat a-aunt | grep 27017
   # mongodb start script
   echo '#!/bin/bash'                                                      > /home/$USER/start_mongodb.sh  
   echo " "                                                               >> /home/$USER/start_mongodb.sh  
   echo "cd ~/"                                                           >> /home/$USER/start_mongodb.sh  
   echo "echo 'mongodb will be available on port 27017'"                  >> /home/$USER/start_mongodb.sh  
   echo "sudo systemctl start mongod"                                     >> /home/$USER/start_mongodb.sh  
   echo "sleep 2"                                                         >> /home/$USER/start_mongodb.sh  
   echo "netstat -aunt | grep 27017"                                      >> /home/$USER/start_mongodb.sh  
   # mongodb stop script
   echo '#!/bin/bash'                                                      > /home/$USER/stop_mongodb.sh  
   echo " "                                                               >> /home/$USER/stop_mongodb.sh  
   echo "cd ~/"                                                           >> /home/$USER/stop_mongodb.sh  
   echo "sudo systemctl stop mongod"                                     >> /home/$USER/stop_mongodb.sh  
   echo "sleep 2"                                                         >> /home/$USER/stop_mongodb.sh  
   echo "netstat -aunt | grep 27017"                                      >> /home/$USER/stop_mongodb.sh  
   chmod +x /home/$USER/*.sh
   # Dowload some files
   mkdir -p /home/$USER/Documents/mongodb/datasets
   cd /home/$USER/Documents/mongodb/datasets
   wget -c  https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/catalog.books.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/credit_card_customers.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/howToImport.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/primer-dataset.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/restaurant.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/students.json
   cd /home/$USER/Documents/mongodb
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/0.about%20json-0.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/1.mongo_CRUD.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/3.mongo_qyeryTextSearch.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/4.fullTextSearch.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/5.mongo_aggregationPipe.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/7.mongo_backupRestore.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/12.accessControl_class_mongo.txt
else
    echo "Mongodb for Ubuntu 22.04 not installed"
fi    

echo " "
echo " "
echo "------------"  
echo "Mongodb install depends upon your ubuntu version"
echo "Check (release or) version now:"
echo "========"
lsb_release -a
echo "========"
echo "Shall I install mongodb db for Ubuntu 24.04? [Y,n]"    # 
read input
input=${input:-Y}
if [[ $input == "Y" || $input == "y" ]]; then
    cd /home/$USER/
    sudo apt-get install gnupg curl
    curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | \
            sudo gpg -o /usr/share/keyrings/mongodb-server-8.0.gpg \
            --dearmor
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list
    sudo apt-get update
    sudo apt-get install -y mongodb-org
    sudo systemctl start mongod
    #On error
    #sudo systemctl daemon-reload
   # Mongosh
   echo "Will install mongosh"
   sleep 4
   wget -qO- https://www.mongodb.org/static/pgp/server-8.0.asc | sudo tee /etc/apt/trusted.gpg.d/server-8.0.asc
   sudo apt-get install gnupg
   wget -qO- https://www.mongodb.org/static/pgp/server-8.0.asc | sudo tee /etc/apt/trusted.gpg.d/server-8.0.asc
   echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list
   sudo apt-get update
   sudo apt-get install -y mongodb-mongosh
   mongosh --version
   netstat a-aunt | grep 27017
   # mongodb start script
   echo '#!/bin/bash'                                                      > /home/$USER/start_mongodb.sh  
   echo " "                                                               >> /home/$USER/start_mongodb.sh  
   echo "cd ~/"                                                           >> /home/$USER/start_mongodb.sh  
   echo "echo 'mongodb will be available on port 27017'"                  >> /home/$USER/start_mongodb.sh  
   echo "sudo systemctl start mongod"                                     >> /home/$USER/start_mongodb.sh  
   echo "sleep 2"                                                         >> /home/$USER/start_mongodb.sh  
   echo "netstat -aunt | grep 27017"                                      >> /home/$USER/start_mongodb.sh 
   # mongodb stop script
   echo '#!/bin/bash'                                                      > /home/$USER/stop_mongodb.sh  
   echo " "                                                               >> /home/$USER/stop_mongodb.sh  
   echo "cd ~/"                                                           >> /home/$USER/stop_mongodb.sh  
   echo "sudo systemctl stop mongod"                                     >> /home/$USER/stop_mongodb.sh  
   echo "sleep 2"                                                         >> /home/$USER/stop_mongodb.sh  
   echo "netstat -aunt | grep 27017"                                      >> /home/$USER/stop_mongodb.sh  
   chmod +x /home/$USER/*.sh
   # Dowload some files
   mkdir -p /home/$USER/Documents/mongodb/datasets
   cd /home/$USER/Documents/mongodb/datasets
   wget -c  https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/catalog.books.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/credit_card_customers.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/howToImport.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/primer-dataset.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/restaurant.json
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/datasets/students.json
   cd /home/$USER/Documents/mongodb
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/0.about%20json-0.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/1.mongo_CRUD.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/3.mongo_qyeryTextSearch.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/4.fullTextSearch.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/5.mongo_aggregationPipe.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/7.mongo_backupRestore.txt
   wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/mongodb/12.accessControl_class_mongo.txt
else
    echo "Mongodb for Ubuntu24.04 not installed"
fi   

# Prevent docker restarts on OS reboot
docker update --restart=no $(docker ps -a -q)



###################
# llama.cpp install--I
# python env remains activated
# source /home/$USER/venv/bin/activate
# https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md
###################
echo "  "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/llamacpp_installed.txt ]; then
	echo "Shall I now install llama.cpp using homebrew ? [Y,n]"   
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
		  # Installing llama.cpp
		  source /home/$USER/venv/bin/activate
		   # Huggingface and llama.cpp related
		  pip install huggingface_hub
		  pip install transformers
		  pip install accelerate
		  brew install llama.cpp
		  wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/misc/run_ggufModel.sh
		  echo 'export PATH="/home/linuxbrew/.linuxbrew/Cellar/llama.cpp/8030/bin:$PATH"'  >> /home/$USER/.bashrc
		  echo "llama.cpp installed"
		  echo "llamacpp_installed.txt" > /home/$USER/llamacpp_installed.txt
		  sleep 2
		  wsl.exe --shutdown
	else
		   echo "llama-cpp not installed"
	fi
fi	



###################
# llama.cpp install-II
# python env remains activated
# source /home/$USER/venv/bin/activate
###################
echo " "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/llamacpp_installed.txt ]; then
	echo "------------"   
	cuda_version=$(nvidia-smi | grep CUDA | awk '{print $9}')
	echo " "
	echo "==========="
	echo "Your installed CUDA version is: $cuda_version"
	echo "If this version is different from 12.4, you will have to first"
	echo "change cu124, to say, cu127 for version 12.7 before installing"
	echo "llama.cpp."
	echo "==========="
	echo " "
	echo "Recomended way to install is using homebrew"
	echo "Shall I now BUILD llama.cpp (if your CUDA version is correct)? [Y,n]"   
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
		  # Installing llama.cpp
		  source /home/$USER/venv/bin/activate
		   # Huggingface and llama.cpp related
		  pip install huggingface_hub
		  pip install transformers
		  pip install accelerate
		  #cu124: is as per cuda version. Get cuda version from nvidia-smi
		  pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu124
		  echo " "                                         | tee -a /home/$USER/error.log
		  echo "Installing llama.cpp"                      | tee -a /home/$USER/error.log
		  echo "------------"                              | tee -a /home/$USER/error.log
		  echo " "                                         | tee -a /home/$USER/error.log
		  git clone https://github.com/ggerganov/llama.cpp
		  cd llama.cpp
		  cmake -B build
		  cmake --build build --config Release
		  cd /home/$USER
		  sleep 2
		  # Create a symlink to models and to gguf folder
		  ln -s /home/$USER/llama.cpp/models/ /home/$USER/
		  ln -s /home/$USER/llama.cpp/models/ /home/$USER/gguf
		  echo 'export PATH="$PATH:/home/$USER/llama.cpp/build/bin"' >> /home/$USER/.bashrc
		  echo " "                                        | tee -a /home/$USER/error.log
		  echo "-------"                                  | tee -a /home/$USER/error.log
		  echo "llama.cpp installed"                      | tee -a /home/$USER/error.log
		  echo "10. llama.cpp installed"                  | tee -a /home/$USER/info.log
		  echo "-------"                                  | tee -a /home/$USER/error.log
		  # Script to start llama.cpp server
		  echo '#!/bin/bash'                                         | tee    /home/$USER/start/start_llamacpp_server.sh
		  echo " "                                                   | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "cd /home/$USER"                                               | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo " "                                                   | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "echo 'llama.cpp server will be available at port: 8080'"            | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "echo 'Script will use model: llama-thinker-3b-preview-q8_0.gguf'"   | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "echo 'Change it, if you like, by changing the script'"              | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo " "                                                                  | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "sleep 10"                                                           | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "source /home/$USER/venv/bin/activate"                          | tee -a /home/$USER/start/start_llamacpp_server.sh
		  echo "llama-server -m /home/$USER/gguf/llama-thinker-3b-preview-q8_0.gguf -c 2048"  | tee -a /home/$USER/start/start_llamacpp_server.sh
		  mkdir /home/$USER/gguf
		  cd /home/$USER/gguf
		  echo "Downloading llama-thinker-3b-preview.q8_0.gguf. Takes time..."
		  sleep 4
		  wget -c https://huggingface.co/mradermacher/Llama-Thinker-3B-Preview-GGUF/resolve/main/Llama-Thinker-3B-Preview.Q8_0.gguf?download=true
		  mv 'Llama-Thinker-3B-Preview.Q8_0.gguf?download=true'  llama-thinker-3b-preview.q8_0.gguf
		  echo "Done...."
		  cd /home/$USER
		  echo "llamacpp_installed.txt" > /home/$USER/llamacpp_installed.txt
		  chmod +x /home/$USER/start/*.sh
		  chmod +x /home/$USER/*.sh
		  sleep 2
		  wsl.exe --shutdown
	else
		  echo "Skipping install of llama.cpp"
	fi
fi	
  

##########################
### Install xinference
# Ref: https://github.com/harnalashok/LLMs/blob/main/xinference.ipynb
##########################

cd /home/$USER
echo " "
echo " "
echo "------------"        
echo "Shall I install xinference? [Y,n]"    
read input
input=${input:-Y}
if [[ $input == "Y" || $input == "y" ]]; then
   source /home/$USER/venv/bin/activate
   pip install xllamacpp --force-reinstall --index-url https://xorbitsai.github.io/xllamacpp/whl/cu124 --extra-index-url https://pypi.org/simple
   sleep 3
   pip install "xinference[llama_cpp]"
   sleep 3
   pip install "xinference[vllm]"
   sleep 3
   pip install "xinference[transformers]"
   sleep 3
    # Start script
    #--------------
    echo '#!/bin/bash'                                         >  /home/$USER/start_xinference.sh
    echo " "                                                   >> /home/$USER/start_xinference.sh
    echo "echo '======'"                                       >> /home/$USER/start_xinference.sh
    echo "echo 'This terminal will remain engaged'"            >> /home/$USER/start_xinference.sh
    echo "echo 'Access xinference, as: http://<hostIP>:9997'"  >> /home/$USER/start_xinference.sh
    echo "echo 'Models are stored in folder ~/.xinference'"   >> /home/$USER/start_xinference.sh
    echo "echo 'Even cached models must first be LAUNCHED to become available'"   >> /home/$USER/start_xinference.sh
    echo "echo 'See file LLMs/xinference.ipynb'"             >> /home/$USER/start_xinference.sh
    echo "echo '======'"                                       >> /home/$USER/start_xinference.sh
    echo "sleep 5"                                             >> /home/$USER/start_xinference.sh
    echo "cd /home/$USER"                                     >> /home/$USER/start_xinference.sh
    echo "source /home/$USER/venv/bin/activate"          >> /home/$USER/start_xinference.sh
    echo "xinference-local --host 0.0.0.0 --port 9997"        >> /home/$USER/start_xinference.sh
    chmod +x *.sh
	sleep 4
	wsl.exe --shutdown
else
     echo "xinference will not be installed"
fi   

##########################
### Install AutoGen Studio
# Ref: https://microsoft.github.io/autogen/stable/user-guide/autogenstudio-user-guide/index.html
# Video: https://www.youtube.com/watch?v=oum6EI7wohM
##########################

cd /home/$USER
echo " "
echo " "
echo "------------"        
echo "Shall I install AutoGen Studio? [Y,n]"    
read input
input=${input:-Y}
if [[ $input == "Y" || $input == "y" ]]; then
   source /home/$USER/venv/bin/activate
   pip install -U autogenstudio
   sleep 3
   # Start script
    #--------------
    echo '#!/bin/bash'                                         >  /home/$USER/start_autogenstudio.sh
    echo " "                                                   >> /home/$USER/start_autogenstudio.sh
    echo "echo '======'"                                       >> /home/$USER/start_autogenstudio.sh
    echo "echo 'This terminal will remain engaged'"            >> /home/$USER/start_autogenstudio.sh
    echo "echo 'Access AutoGen Studio, as: http://localhost:8081'"  >> /home/$USER/start_autogenstudio.sh
    echo "echo 'Project folder is: /home/$USER/autogenProject'"  >> /home/$USER/start_autogenstudio.sh
    echo "echo 'Delete earlier project folder as: rm -rf ~/autogenProject'"  >> /home/$USER/start_autogenstudio.sh
    echo "echo '======'"                                       >> /home/$USER/start_autogenstudio.sh
    echo "sleep 5"                                             >> /home/$USER/start_autogenstudio.sh
    echo "cd /home/$USER"                                      >> /home/$USER/start_autogenstudio.sh
    echo "source /home/$USER/venv/bin/activate"           >> /home/$USER/start_autogenstudio.sh
    echo "autogenstudio ui --host 127.0.0.1 --port 8081 --appdir ./autogenProject"       >> /home/$USER/start_autogenstudio.sh
    chmod +x *.sh
else
     echo "AutoGen Studio will not be installed!"
fi 


##########################
### Install OpenNotebook
# Ref: https://github.com/lfnovo/open-notebook/blob/main/docs/1-INSTALLATION/docker-compose.md
##########################

echo " "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/opennotebook_installed.txt ]; then
    echo " "
    echo " "
	echo "------------"   
	echo "Shall I install OpenNotebook docker? [Y,n]"    # 
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
	    echo " "
	    echo " "
		mkdir /home/$USER/opennotebook
		cd /home/$USER/opennotebook
		wget -c https://raw.githubusercontent.com/harnalashok/LLMs/refs/heads/main/install_ai_tools/opennotebook/docker-compose.yml
		docker compose up -d
		sleep 4
		# Check health of system
		curl http://localhost:5055/health
		echo "opennotebook_installed.txt" > /home/$USER/opennotebook_installed.txt
		cd /home/$USER
		echo "Open browser to: http://localhost:8502"
		sleep 4
		wsl.exe --shutdown
	else
	    echo "OpenNotebook not installed"
	fi
fi


#####################3
# portrainer docker
######################

echo " "
echo " "
if [ ! -f /home/$USER/portainer_installed.txt ]; then
    echo " "
    echo " "
	echo "------------"        
	echo "Shall I install portainer docker? [Y,n]"    # Else docker chromadb may be installed
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
	   cd /home/$USER
	   # Installing portrainer
	   echo "Installing portainer docker "                             | tee -a /home/$USER/info.log
	   # Script to start portainer container
	   echo '#!/bin/bash'                                              > /home/$USER/start/start_portainer.sh
	   echo " "                                                       >> /home/$USER/start/start_portainer.sh
	   echo "cd /home/$USER"                                          >> /home/$USER/start/start_portainer.sh
	   echo "echo '#========'"                                        >> /home/$USER/start/start_portainer.sh
	   echo "echo '#Access portainer at:'"                            >> /home/$USER/start/start_portainer.sh
	   echo "echo '#https://127.0.0.1:9443'"                          >> /home/$USER/start/start_portainer.sh
	   echo "echo '#User: admin; password: foreschoolmgt'"            >> /home/$USER/start/start_portainer.sh
	   echo "echo '#=========='"                                      >> /home/$USER/start/start_portainer.sh
	   #echo "cd /home/$USER/portainer/"                               >> /home/$USER/start/start_portainer.sh
	   echo "docker start portainer"                                  >> /home/$USER/start/start_portainer.sh
	   echo "netstat -aunt | grep 9443"                               >> /home/$USER/start/start_portainer.sh
	   #
	   echo '#!/bin/bash'                                              > /home/$USER/stop/stop_portainer.sh
	   echo " "                                                       >> /home/$USER/stop/stop_portainer.sh
	   echo "cd /home/$USER"                                          >> /home/$USER/stop/stop_portainer.sh
	   #echo "cd /home/$USER/portainer/"                               >> /home/$USER/stop/stop_portainer.sh
	   echo "docker stop portainer"                                   >> /home/$USER/stop/stop_portainer.sh
	   echo "netstat -aunt | grep 9443"                               >> /home/$USER/stop/stop_portainer.sh
	   #
	   cd /home/$USER
	   docker volume create portainer_data
	   # This is one long line command
	   # To change port 8000 to a different value, see: https://github.com/portainer/portainer-docs/issues/91#issuecomment-1184225862
	   # Install portainer community edition (ce)
	   #docker run -d -p 8888:8000 -p 9443:9443 --name portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:2.21.5
	   docker run -d -p 8000:8000 -p 9443:9443 --name portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:lts
	   sleep 4
	   echo "portainer_installed.txt"  >  /home/$USER/portainer_installed.txt
	   wsl.exe --shutdown
	else
	   echo "Portainer not installed"
	fi  
fi	



#################
# smolagents
#################

cd /home/$USER
if [ ! -f /home/$USER/smoll_installed.txt ]; then
    deactivate
	cd /home/$USER
	sleep 10
    echo " "
    echo " "
	echo "Installing smollagents.."
    sleep 3
	# Activate python environment at 'smollagents'
	#  for installing smollagents
	##############
	# Create python virtual env
	##############
	python3 -m venv /home/$USER/smollagents
	source /home/$USER/smollagents/bin/activate
	# 1.6 Essentials software
    # Install smolagents
	# Refer: https://huggingface.co/docs/smolagents/installation#installation-options
	pip install --upgrade pip
	pip install "smolagents[gradio]"
	pip install "smolagents[toolkit]"
	pip install "smolagents[mcp]"
	pip install "smolagents[litellm]"		
	pip install 'smolagents[transformers]'
	pip install -U "huggingface_hub[cli]"
	pip install -U huggingface_hub
	pip install ddgs
	# Essentials software
	pip install spyder numpy scipy pandas matplotlib sympy cython
	pip install jupyterlab
	pip install ipython
	pip install notebook
	pip install -U streamlit
	pip install plotly

	# Create script to activate 'smollagents' env
	echo "echo 'To activate smollagents virtual envs, activate as:' "         > /home/$USER/activate_smollagents_venv.sh
	echo "echo '         source /home/$USER/smollagents/bin/activate' "      >>  /home/$USER/activate_smollagents_venv.sh
	echo "echo 'OR as:   . /home/$USER/smollagents/bin/activate' "           >>  /home/$USER/activate_smollagents_venv.sh
	echo "echo '(Note the change in prompt after activating)' "                >>  /home/$USER/activate_smollagents_venv.sh
	echo "echo '(To deactivate, just enter the command: deactivate)' "         >>  /home/$USER/activate_smollagents_venv.sh
	echo "source /home/$USER/smollagents/bin/activate"                           >>  /home/$USER/activate_smollagents_venv.sh
	cp /home/$USER/activate_smollagents_venv.sh  /home/$USER/start/activate_smollagents_venv.sh
	cp /home/$USER/activate_smollagents_venv.sh /home/$USER/stop/activate_smollagents_venv.sh
	chmod +x /home/$USER/*.sh
	sleep 2
	echo "  "
	echo "====="
	echo "Putting HF token in .bashrc"
	echo "====="
	echo 'export HF_TOKEN="hf_CjBhzZFXvJNHLjuZQZBHTzGLDEJoxmWguFFORE"' >> /home/$USER/.bashrc
	sleep 5
	chmod +x /home/$USER/*.sh
	echo "smoll_installed.txt" > /home/$USER/smoll_installed.txt
	pip list > /home/$USER/packagesInSmollagents_env.txt
	wsl.exe --shutdown
else
    echo "  "
fi	


##########################
### Install RAGflow
# Ref: https://github.com/infiniflow/ragflow
#      https://github.com/infiniflow/ragflow/issues/9866   
##########################

echo " "
echo " "
cd /home/$USER
if [ ! -f /home/$USER/ragflow_installed.txt ]; then
    echo " "
    echo " "
	echo "------------"   
	echo "Shall I install RAGFlow docker? [Y,n]"    # 
	read input
	input=${input:-Y}
	if [[ $input == "Y" || $input == "y" ]]; then
	    echo " "
	    echo " "
	    echo "============"
	    echo "Will also set memory for ragflow docker container. It should be large enough"
	    echo "Memory parameter is MEM_LIMIT in ragflow/docker/.env file"
	    echo "You can press ctrl+c just now to review it."
	     echo "============"
	    sleep 10
	    cd /home/$USER/
	    echo "Installing RagFlow docker"
	    echo "After installation, access ragflow, as: http://<hostIP>:800"
	    sleep 5
	    # Start script
	    #--------------
	    echo '#!/bin/bash'                                         >  /home/$USER/start_ragflow.sh
	    echo " "                                                   >> /home/$USER/start_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/start_ragflow.sh
	    echo "echo 'RagFlow port is 800'"                          >> /home/$USER/start_ragflow.sh
	    echo "echo 'Access ragflow, as: http://<hostIP>:800'"       >> /home/$USER/start_ragflow.sh
		echo "echo 'Your IP is' "                                   >> /home/$USER/start_ragflow.sh
		echo "hostname -I | awk ' {print \$1 } '"                   >> /home/$USER/start_ragflow.sh
	    echo "echo 'Check docker logs as: docker-ragflow-gpu-1'"   >> /home/$USER/start_ragflow.sh
	    echo "echo 'Memory parameter: MEM_LIMIT is in ragflow/docker/.env file'" >> /home/$USER/start_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/start_ragflow.sh
	    echo "sleep 4"                                             >> /home/$USER/start_ragflow.sh
	    echo "cd /home/$USER/ragflow/docker"                        >> /home/$USER/start_ragflow.sh
	    echo "docker compose -f docker-compose.yml up -d"       >> /home/$USER/start_ragflow.sh
	    echo "netstat -aunt | grep 800"                             >> /home/$USER/start_ragflow.sh
        # ReStart script
	    #--------------
	    echo '#!/bin/bash'                                         >  /home/$USER/restart_ragflow.sh
	    echo " "                                                   >> /home/$USER/restart_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/restart_ragflow.sh
	    echo "echo 'RagFlow will be restarted'"                    >> /home/$USER/restart_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/restart_ragflow.sh
	    echo "sleep 4"                                             >> /home/$USER/restart_ragflow.sh
	    echo "bash stop_ragflow.sh"                                >> /home/$USER/restart_ragflow.sh
	    echo "sleep 3"                                             >> /home/$USER/restart_ragflow.sh
	    echo "bash start_ragflow.sh"                               >> /home/$USER/restart_ragflow.sh
	    echo '#!/bin/bash'                                          > /home/$USER/volumes_ragflow.sh
	    echo "echo 'RagFlow docker volumes'"                        >> /home/$USER/volumes_ragflow.sh
	    echo "echo 'Located under /var/lib/docker/volumes/'"        >> /home/$USER/volumes_ragflow.sh
	    echo "echo 'Should be: esdata01, mysql_data, minio_data, redis_data'"  >> /home/$USER/volumes_ragflow.sh
	    echo "sudo ls -la /var/lib/docker/volumes/"                 >> /home/$USER/volumes_ragflow.sh
	    ln -T /home/$USER/volumes_ragflow.sh  /home/$USER/about_ragflow.sh
	
	    echo '#!/bin/bash'                                          > /home/$USER/logs_ragflow.sh
	    echo " "                                                   >> /home/$USER/logs_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/logs_ragflow.sh
	    echo "echo 'This terminal will remain engaged'"            >> /home/$USER/logs_ragflow.sh
	    echo "echo 'logs will continue to flow into this terminal'"      >> /home/$USER/logs_ragflow.sh
	    echo "echo 'logs will also be saved to ~/logs_ragflow.txt'"      >> /home/$USER/logs_ragflow.sh
	    echo "echo 'You can come out of it by pressing ctrl+c'"      >> /home/$USER/logs_ragflow.sh
	    echo "echo '======'"                                       >> /home/$USER/logs_ragflow.sh
	    echo "sleep 10"                                             >> /home/$USER/logs_ragflow.sh
	    echo "cd /home/$USER/ragflow/docker"                       >> /home/$USER/logs_ragflow.sh
	    echo "docker logs -f docker-ragflow-gpu-1"                 >> /home/$USER/logs_ragflow.sh
        #
	    # Start all
	    #--------------
	    echo '#!/bin/bash'                                         >  /home/$USER/start_all.sh
	    echo " "                                                   >> /home/$USER/start_all.sh
	    echo "echo '======'"                                       >> /home/$USER/start_all.sh
	    echo "echo 'Starting ollama, ragflow, xinference'"         >> /home/$USER/start_all.sh
	    echo "echo '======'"                                       >> /home/$USER/start_all.sh
	    echo "sleep 3"                                             >> /home/$USER/start_all.sh
	    echo "bash start_ollama.sh"                                >> /home/$USER/start_all.sh
		echo "sleep 1"                                             >> /home/$USER/start_all.sh
	    echo "bash start_xinference.sh"                            >> /home/$USER/start_all.sh
		echo "sleep 1"                                             >> /home/$USER/start_all.sh
	    echo "bash start_ragflow.sh"                               >> /home/$USER/start_all.sh
		echo "bash launch_xinference_model.sh"                     >> /home/$USER/start_all.sh
		# -------------------------
	    # Delete/Remove ragflow containers, images and volumes
		#---------------
	    echo '#!/bin/bash'                                          > /home/$USER/docker/del_rf_containers.sh
		echo "echo '=============='"           >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Will delete RagFlow containers, images and volumes'"      >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Press ctrl+c to exit now. Will wait for 8secs'"           >> /home/$USER/docker/del_rf_containers.sh
		echo "echo '================'"           >> /home/$USER/docker/del_rf_containers.sh
	    echo "sleep 8"                                             >> /home/$USER/docker/del_rf_containers.sh
	    echo "cd /home/$USER"                                      >> /home/$USER/docker/del_rf_containers.sh
	    echo " "                                                   >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo '======'"                                       >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Stopping RagFlow'"                             >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo '======'"                                       >> /home/$USER/docker/del_rf_containers.sh
	    echo "./stop_ragflow.sh"                                   >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Deleting containers now...'"                   >> /home/$USER/docker/del_rf_containers.sh
	    #
	    echo "echo '1.Deleting ragflow-server'"                    >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker rm docker-ragflow-gpu-1"                      >> /home/$USER/docker/del_rf_containers.sh
	    #
	    echo "echo '2.Deleting ragflow-mysql'"                     >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker rm docker-mysql-1"                             >> /home/$USER/docker/del_rf_containers.sh
	    #
	    echo "echo '3.Deleting ragflow-redis'"                      >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker rm docker-redis-1"                              >> /home/$USER/docker/del_rf_containers.sh
	    #
	    echo "echo '4.Deleting ragflow-minio'"                     >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker rm docker-minio-1"                             >> /home/$USER/docker/del_rf_containers.sh
	    #
	    echo "echo '5.Deleting ragflow-es-01'"                     >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker rm docker-es01-1"                             >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo ' '"                                            >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Deleting volumes'"                             >> /home/$USER/docker/del_rf_containers.sh 
	    echo "cd /home/$USER/ragflow/docker"                       >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker compose down --volumes"                       >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo ' '"                                            >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Deleting images..'"                            >> /home/$USER/docker/del_rf_containers.sh
	    echo "docker compose down --rmi all"                       >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo '  '"                                           >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo 'Next, delete folder: /home/$USER/ragflow/'"     >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo ' '"                                            >> /home/$USER/docker/del_rf_containers.sh
	    echo "echo ' '"                                            >> /home/$USER/docker/del_rf_containers.sh
	    echo "cd /home/$USER"                                      >> /home/$USER/docker/del_rf_containers.sh
	    echo "./volumes_ragflow.sh"                                >> /home/$USER/docker/del_rf_containers.sh   
		echo "rm /home/$USER/ragflow_installed.txt"                >> /home/$USER/docker/del_rf_containers.sh  
		echo "sudo rm -rf /home/$USER/ragflow"                     >> /home/$USER/docker/del_rf_containers.sh 
		echo "rm /home/$USER/docker/del_rf_containers.sh"          >> /home/$USER/docker/del_rf_containers.sh
		echo "rm /home/$USER/rm_ragflow.sh"                        >> /home/$USER/docker/del_rf_containers.sh
		echo "rm /home/$USER/delete_ragflow.sh"                    >> /home/$USER/docker/del_rf_containers.sh
		echo "rm /home/$USER/about_ragflow.sh"                     >> /home/$USER/docker/del_rf_containers.sh
	    cd /home/$USER/docker
	    chmod +x *.sh
	    cd /home/$USER
		ln -sT /home/$USER/docker/del_rf_containers.sh   delete_ragflow.sh
		ln -sT /home/$USER/docker/del_rf_containers.sh   rm_ragflow.sh
		#
	    chmod +x *.sh  
	    #
	    # Stop script
	    #-------------
	    echo '#!/bin/bash'                                        >  /home/$USER/stop_ragflow.sh
	    echo " "                                                  >> /home/$USER/stop_ragflow.sh
	    echo "cd ~/"                                              >> /home/$USER/stop_ragflow.sh
	    echo "echo 'ragflow Stopping'"                            >> /home/$USER/stop_ragflow.sh
	    echo "cd /home/$USER/ragflow/docker"                      >> /home/$USER/stop_ragflow.sh
	    echo "docker compose -f docker-compose.yml stop "     >> /home/$USER/stop_ragflow.sh
	    #
	    chmod +x /home/$USER/*.sh
	    chmod +x /home/$USER/*.sh
	    # Installation script
	    sudo sysctl -w vm.max_map_count=262144
	    echo "vm.max_map_count=262144" | sudo tee -a /etc/sysctl.conf
	    git clone https://github.com/infiniflow/ragflow.git
	    
	    cd ragflow/docker
		# which version to install
		git checkout v0.23.1
		# Change some port numbers as per our conveience
	    sed -i 's/SVR_WEB_HTTP_PORT=80/SVR_WEB_HTTP_PORT=800/' .env
	    sed -i 's/SVR_WEB_HTTPS_PORT=443/SVR_WEB_HTTPS_PORT=1443/' .env
	    #
	    # Increase memory available for docker as files may be large (20gb)
	    echo "Will now set memory for ragflow docker container. It should be large enough"
	    sleep 4
	    # Use GPU for deepdoc
	    sed -i '1i DEVICE=gpu' .env
	    # Change RAM available
	    sed -i '/MEM_LIMIT=8073741824/c\MEM_LIMIT=20073741824' /home/$USER/ragflow/docker/.env
	    docker compose -f docker-compose.yml up -d
		sleep 80
	    echo " "
	    echo " "
	    echo "==========="
	    echo "Will Initialise ragflow. Use ctrl+c to break AFTER process has started."
	    echo "==========="
	    echo " "
	    echo " "
		echo "ragflow_installed.txt" > /home/$USER/ragflow_installed.txt
	    docker logs -f docker-ragflow-gpu-1
		# Prevent docker restarts on OS reboot
        docker update --restart=no $(docker ps -a -q)
		
	else
	     echo "Ragflow will not be installed"
	fi  
fi
# Prevent docker restarts on OS reboot
docker update --restart=no $(docker ps -a -q)

 


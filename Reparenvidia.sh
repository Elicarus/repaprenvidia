sudo apt update && sudo apt -y upgrade
sudo apt -y install linux-headers-$(uname -r) dkms &

sudo apt -y purge '^nvidia-.*' '^libnvidia-.*' '^cuda-.*'

sudo apt autoremove -y
sudo apt install nvidia-driver-620-open -y

dkms status

source ~/.bashrc

nvidia-smi

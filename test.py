import questionary
import subprocess

cus = questionary.checkbox("O que desejafazer?",
choices=['Debian',"algo",'mais']).ask()

if ', '.join(cus) == Debian:
    subprocess.run(['proot-distro login debian'])

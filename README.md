# Auto-VENV-on-RaspberryPi-
A bash mod that makes a pi terminal auto activate the VENV if you cd into or activate terminal in a folder with a VENV. Will switch VENVs as you move and disconnect on close. 

**Confiuguration**

Open ~/.bashrc in an editor:

    nano ~/.bashrc

Scroll to the bottom and add this code

Save and exit (Ctrl+O, Enter, Ctrl+X)

Then reload your shell via

    source ~/.bashrc  

There's no on/off toggle, to "shut off" you'll need to comment out or remove the code

That is the same process - nano in and edit :) 



**What Happens**


When you cd into a project folder:

The custom cd() function runs automatically.

If that folder contains a venv/bin/activate, it activates it.

If you leave a folder with an active venv, it deactivates.

When you open a terminal directly inside a project folder (like pressing F4):

The last block checks immediately if there’s a venv/bin/activate in the current directory.

If found, it activates it right away.

The # --- End auto-activate snippet --- line is just a comment marker — safe and good for readability.


**Notes / Best Practices**

You should place this near the bottom of your ~/.bashrc — below other aliases or functions — so it loads after everything else.

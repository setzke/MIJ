java -jar .\forge-1.20.1-47.4.28-installer.jar --installServer
echo. >> user_jvm_args.txt
echo -Xmx16G >> user_jvm_args.txt
echo -XX:+UseZGC >> user_jvm_args.txt
echo -javaagent:unsup.jar >> user_jvm_args.txt
echo run.bat nogui > _run-nogui.bat

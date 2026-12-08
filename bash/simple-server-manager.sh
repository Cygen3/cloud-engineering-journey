#!/usr/bin/env bash

#adding five server name in this project do with for loop
# Adding with array list

servers=( "MainServer" "DomainServer" "NetworkServer" "ManagementServer" "BackupServer" )

show_server(){
	for server in "${servers[@]}"; do
		echo "The server List: $server"
	done
}

# Adding a Server in the array list
add_server(){
	add="SQlServer"
	if [[ -n "$add" ]]; then
	servers+=("$add")
	echo "Server adding Succesfully: $add"
	else
		echo "Error: Server name is empty"
	fi
}

# Remove a server on the arry list

rem_server(){
	num=2
	if [[ -v "servers[$num]" ]]; then
		echo "Deleted Server: ${servers[$num]}"
		unset "servers[$num]"
	else
		echo "Not Found"
	fi
}


# Here i count the elements index on the array
count_server(){
    server_indexes=("${!servers[@]}")

    for index in "${server_indexes[@]}"; do

        if [[ "${servers[$index]}" == "NetworkServer" ]]; then
            echo "Skipped Server: ${servers[$index]}"
            continue
        fi

        echo "Index: $index | ${servers[$index]}"
    done
}
# If i want print three server onth the array list this way i can do
stop_server(){
	server_indexes=("${!servers[@]}")
	num=0

	while [[ "$num" -lt "${#server_indexes[@]}" ]]; do
		index=${server_indexes[$num]}

		if [[ "${servers[$index]}" == "ManagementServer" ]]; then
           		 echo "Stop server here: ${servers[$index]}"
            		break
        	fi
			 echo "Server: ${servers[$index]}"
			num=$((num+1))
	done
}

#if i want hide a or more server  in the array list this way i can do 
con_server(){
    for index in "${!servers[@]}"; do

        if [[ "$index" -eq 2 || "$index" -eq 3 ]]; then
            echo "Skipped Server: ${servers[$index]}"
            continue
        fi

        echo "Server: ${servers[$index]}"
    done
}
#counting index number and reaming index on the array
vali_index(){
	echo "Index are remaining: ${!servers[@]}"
}



show_server
vali_index

echo""
add_server
show_server
vali_index

echo ""
echo " ----------------Delete Server-------------------- "
echo""
rem_server
show_server
vali_index

echo ""
count_server
vali_index

echo ""
stop_server
vali_index

echo ""
con_server
vali_index

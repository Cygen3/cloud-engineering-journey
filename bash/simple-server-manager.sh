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
	count=0

	while [[ "$count" -lt "${#server_indexes[@]}" ]]; do
		index=${server_indexes[$count]}

		if [[ "${servers[$count]}" == "NetworkServer" ]]; then
		echo "Skiped Server: ${servers[$index]}"
		count=$((count+1))
		continue
		fi

	echo "Index: $index | ${servers[$index]}"
	count=$((count+1))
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
	num=0
	while [[ "$num" -lt "${#servers[@]}" ]]; do
		if [[ $num -eq 2 ||  $num -eq 3 ]]; then
			echo "Skiped server: ${servers[$num]}"
				num=$((num+1))
			continue
		else
			echo "Delete or Skipped the server"
		fi
	echo "Server: ${servers[$num]}"
	num=$((num+1))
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

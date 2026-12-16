if (is_callable(destroy_method)) {
	with(creator) {
		script_execute(other.destroy_method)
	}
};
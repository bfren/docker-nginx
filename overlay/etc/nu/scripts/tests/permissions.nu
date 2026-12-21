use std/assert


#======================================================================================================================
# ownership - the master process runs as root, so www must not be able to change what it loads
#======================================================================================================================

export def etc__is_given_to_root_on_start [] {
    let owner = open --raw /etc/bf/ch.d/10-nginx | parse --regex '(?m)^/etc/nginx (?<owner>\S+)' | get owner

    assert equal ["root:www"] $owner
}

export def lib__is_owned_by_root_and_not_changed_on_start [] {
    for x in ["/var/lib/nginx" "/var/lib/nginx/tmp"] {
        assert equal "root 755" (^stat -c "%U %a" $x | str trim) $"($x) should be owned by root"
    }
    assert not (open --raw /etc/bf/ch.d/10-nginx | str contains "/var/lib/nginx") "www should not be given /var/lib/nginx"
}

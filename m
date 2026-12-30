Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660919;
	b=C1Q4LWBvSsY9GgBJ1lPmSjurYlnzmB8g7fkYMStJwnjA2Q/h12Bv8Pi+qpFNe6gSs+o/
	 4uOwCPmuwXAltZN3MMOzrWW6d3cO/jdBmq/Iue5sihwbc78DAZvkeNpxnUXol4z1AWj+e
	 M67w0ZfNpgIjm5C0Am0zAWJ9cWq5IwlGqsLa0FHcw2kUa+5uZew0IJ+E0OL3m1a76aUsr
	 vfJyuwegwh0pAfYWgLNxLSjJNnVwquhkgRZ9eMCiryKYrqKzHQktD6s8HgME9vhYevrCT
	 LPS1XqOoLseSXYRnZ0eOmehG7hokhdHObCzL5BECbmkgtUOceHo0PDx/OUq8TODeZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660919;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zTVJILq53WcGvMvdcVQU2XRhyK2bweNVsWTAqO1mv9o=;
	b=b4aYtklDa91CYuWAfTSITPh3cLkDuGgIdBD7VVs4EdzLVJ6b+69uLEsxs6DzWVY/kxCn
	 LU/zlvTDfS1ySTA34a5+SATgOwfLSExbqTNB4tpLuLLDpLBeYiavp87LjpJs3CAEnrHfn
	 Zv3xbGizLMnccvg98WM2S0YHrz5Tcs90pznASnCC4TQhqqNTuaiCr3/GdFcRwpb6etvBq
	 PWWVxb3lXw4pmyRygOq6pq/GKtbnrLtQnlf80MGFLPbH0Jomkr8JvZRIqdtImV5xrSOLr
	 fb4842qye2tJSzwDH0v1EcHSYyYZJnn94Jk15O9eIxvDMavSZAPGzEgru5Tv7VWtdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah3cRmGT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C576E606A68B;
	Wed, 30 Dec 2026 20:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah3cRmGT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774521F000DB;
	Wed, 30 Dec 2026 20:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660919;
	bh=zTVJILq53WcGvMvdcVQU2XRhyK2bweNVsWTAqO1mv9o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ah3cRmGT0U4C0APl8n/tt0R+wcpONWynJCjpDrRy/sFennt8SXN44R8HyYIujd9wv
	 AWaYi31jm8/vtHED2mwwaTjSSTlUHSdBEda9+GEmmW1mYYYHyEjVoPcSdc7MOu/DaG
	 aTNkS4fHM4rkepoRDsAqX51V5/zLx8qDykSBa3sBnsJXsQuDJq6Og6BLGeIgmYrYdF
	 fHd1SWk2HSOTuBgQWuVCnveN73Ir2fUuY6Sjx019fNFj8FplCRv/S4ODkZur/5drb+
	 vEWbirk2nLn8mm12OhtYuTrM3BtREYt7G6qPeP3D733H+/rIBTpWh1qAMGSLOeVQfe
	 xDi1Eh/GWZ6Hg==
Subject: Re: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not requested
 by the kernel
From: netdev-bot+sashiko@kernel.org
To: titouan.ameline@gmail.com
Cc: dhowells@redhat.com, jarkko@kernel.org, trondmy@kernel.org,
 anna@kernel.org, sfrench@us.ibm.com, jlayton@kernel.org, wang840925@gmail.com,
 bjschuma@netapp.com, bcodding@hammerspace.com, blum@kernel.org,
 tim.bird@sony.com, x-professor@outlook.com, keyrings@vger.kernel.org,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, nibi8z@proton.me,
 kuba@kernel.org
Date: Wed, 30 Dec 2026 20:01:58 +0000
Message-ID: <179866091807.2435140.890091568985067196@kernel.org>
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix leaves the sandbox escape described in its commit
  message reachable through filesystem mount parameters.
- [Low] Documentation/networking/dns_resolver.rst ("Reading DNS Keys from
  Userspace", lines 109-113) still says dns_resolver keys can be read…
- [Low] dns_resolver: data race on dns_resolver_cache in
  init_dns_resolver()

--

keys, dns: reject dns_resolver keys not requested by the kernel

This commit adds a ->vet_description() hook to the dns_resolver key type so
that keys can only be created under the private dns_resolver_cache
credentials. The aim is to stop request_key(2) and add_key(2) from being used
in an isolated network namespace to trigger the /sbin/request-key upcall,
which runs in the initial network namespace.

> This is visible to userspace: request_key(2) and add_key(2) can no longer
> create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
> That includes testing a request-key.conf rule by hand with keyctl.

[Severity: Low]
Should this also mention that reading dns_resolver keys from userspace stops
working for ordinary processes, and should the documentation be updated to
match?

The section "Reading DNS Keys from Userspace" in
Documentation/networking/dns_resolver.rst still says:

    Keys of dns_resolver type can be read from userspace using keyctl_read() or
    "keyctl read/print/pipe".

With dns_resolver_vet_description() in place, the only keys left are the ones
created through dns_query(). construct_alloc_key() in
security/keys/request_key.c grants Read on those to possessors only, and the
owning user gets View:

    perm |= KEY_USR_VIEW;
    if (ctx->index_key.type->read)
        perm |= KEY_POS_READ;

The .dns_resolver keyring set up in init_dns_resolver() gives the user only
KEY_USR_VIEW | KEY_USR_READ, with no Search or Link, so a process can't come
to possess the cached keys through it.

Doesn't keyctl_read_key() then return -EACCES for any process following the
documented steps, including root? The exception appears to be a request-key
helper holding the authorisation key during an upcall.

Could that section be removed or rewritten in this patch, and the loss of the
read interface be noted in the changelog?

> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d63636..68def1b7596e2 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c

[ ... ]

> @@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
>  
>  #define	DNS_ERRORNO_OPTION	"dnserror"
>  
> +static int dns_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() != dns_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}

[Severity: Low]
Does this introduce a data race on dns_resolver_cache while the module
is loading?

init_dns_resolver() registers the key type before it assigns the
pointer that the new hook reads:

net/dns_resolver/dns_key.c:init_dns_resolver() {
    ...
	ret = register_key_type(&key_type_dns_resolver);
    ...
	dns_resolver_cache = cred;
    ...
}

Once register_key_type() drops key_types_sem, the type is visible to
key_type_lookup(). With CONFIG_DNS_RESOLVER=m, userspace is already
running at that point, so a concurrent add_key(2) or request_key(2) can
reach dns_resolver_vet_description() and do a plain load of
dns_resolver_cache while init_dns_resolver() does a plain store to it.
The reader holds key_types_sem for read, but the writer holds no lock,
so nothing orders the two accesses.

The result of the check is not affected. The pointer is only compared
and never dereferenced, current_cred() is never NULL, and no caller can
be running with the new cred yet, so both the old and the new value give
-EPERM. It is still a race that KCSAN could report, and it is new with
this patch, since no key_type_dns_resolver callback looked at
dns_resolver_cache before.

Could init_dns_resolver() finish setting up cred and assign
dns_resolver_cache before calling register_key_type()? The release and
acquire of key_types_sem would then order the store before any reader
that can find the type.

If you go that way, the error path needs some care. When
register_key_type() fails, dns_resolver_cache would have to be reset to
NULL. Also, once cred->thread_keyring points to the keyring, put_cred()
drops that reference, so the separate key_put() on the keyring would
have to be skipped to avoid a double put.

[Severity: High]
Can the isolation bypass described in the commit message still be reached
through filesystem mount parameters?

dns_query() installs these credentials for every caller, so the check in
dns_resolver_vet_description() passes no matter who supplied the name:

net/dns_resolver/dns_query.c:dns_query() {
    ...
	scoped_with_creds(dns_resolver_cache)
		rkey = request_key_net(&key_type_dns_resolver, desc, net, options);
    ...
}

An unprivileged process that unshares its user, mount and network namespaces
passes the may_mount() check in fsopen(). It can then call fsconfig() with
FSCONFIG_SET_STRING, and vfs_fsconfig_locked() hands the parameter straight to
the filesystem:

fs/fsopen.c:vfs_fsconfig_locked() {
    ...
		return vfs_parse_fs_param(fc, param);
    ...
}

mount_capable() is only checked later, in vfs_cmd_create(). do_new_mount() has
the same ordering for mount(2), since it parses "source" before calling
mount_capable().

For afs, a source such as "%attacker.example:vol" gives:

afs_parse_source()
  afs_lookup_cell(..., AFS_LOOKUP_CELL_DIRECT_MOUNT, ...)
    [ cell manager work ]
    afs_update_cell()
      afs_dns_query()
        dns_query(cell->net->net, "afsdb", cell->name, ...)

For ceph with CONFIG_CEPH_LIB_USE_DNS_RESOLVER=y, a source such as
"attacker.example:/" gives:

ceph_parse_source()
  ceph_parse_old_source()
    ceph_parse_mon_ips()
      ceph_parse_ips()
        ceph_parse_server_name()
          ceph_dns_resolve_name()
            dns_query(current->nsproxy->net_ns, NULL, name, ...)

The ceph "mon_addr" option reaches the same code through
ceph_parse_mon_addr().

In both cases, wouldn't /sbin/request-key still run in the initial network
namespace for a name chosen by the sandboxed process, as it did before this
patch?

Some of the result also appears to be visible to the caller. afs lists the
resolved server names and addresses in the per-cell "vlservers" proc file,
which is mode 0444 and created in the caller's own network namespace. For
ceph, the fsconfig() return value shows whether the name resolved.

Would it make sense to refuse or confine the upcall based on the requesting
network namespace, for example in dns_query(), or to defer DNS resolution in
these parsers until after the mount_capable() check?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229001646.338502-1-titouan.ameline%40gmail.com

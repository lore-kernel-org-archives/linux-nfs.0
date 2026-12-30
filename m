Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660921;
	b=t/OhDVsR0caBJseYPQKZGpC4glVSwxSU2TE4xZOZ8XZpN2nvta5r5G2bLWjidCSAB84q
	 rQN0cfZEUX4Ahv5qshxRjIg2QD3bousTkmFE4KetEby7HF2WN3lq8M6sQE9wsX6UOO1QH
	 eCByBX8n3bsOTudhyDZl1qSwltwZUJ3cO1oIHcggL1i5x/0WLH3dN8ROXxeGuDBfG+I7U
	 n4ZWmaxxPfWGGFNzErdbJHDiaAFAv/PK92YCnASwggTETSbmbXKPLVnDrCXnlyna4FOLV
	 QkasGPrsCmOudix7G1b8bEgcJHqO4ovjCpMNZPzrfOfLHTxDSwR36X0hPovku43EfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TogvqEWs0uPmWePjeC1cl/60o3gbVcK7khdY5xFABlw=;
	b=PI7xe75RVjFrWsKyWWmuusmqVL/fG9eSK1tMnuS65JfGuFT1S5zQK1eoOeFS7bNLAUl5
	 +gs7xdzzL6ViK9pFsgtgRnZJw14s1Yg9uZiwTJo8fHGKDonTgS8Uo8Bq1gtA5MeGgGx/P
	 nBMw6lIYFf3RZD2vwp8ak0m8xJFUs+8yCGMlYswwZgJIBZhtp3Frz6hGoTf4cMwGugC4r
	 LtYOhHPfcBTiAOKzTu2Ue1IWBP3qbKgAHxwXWMrGea3aBUc20Tzye9YSQZhuoOp9qBBd6
	 fJ4+LEsAFdzZywAeKDUZ4CoKZyK+5Xpv8jtiO5CkR7vmFZEpuOeoBsdYPLyv32M4JPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0PJ4v8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5168F606A689;
	Wed, 30 Dec 2026 20:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0PJ4v8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28FF1F000E4;
	Wed, 30 Dec 2026 20:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660921;
	bh=TogvqEWs0uPmWePjeC1cl/60o3gbVcK7khdY5xFABlw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A0PJ4v8i6wx0fKwFtMbN7gRnfdYfpX0fsg3553EIVIHCQmtVrmAwF0dziytjwK9il
	 UK3Cb+v8OIiphhK75DbNtLbE2VCno9vG+p8lK1i9WLBZThc00GvMu9zI/PhfEb8J27
	 AovdlgVAj3aDsV9coB/zN3yxSI900ieyi9qJ+V7342J2D43OAEOOiM+93Pi17kzm3D
	 HgaAEmrgBXEcZlEMMoEE/uGOkmnG+bTBKcxMHyPYcJ84322jAUJ+wJVs7sYHHLwPiC
	 kxfqRSQJBIoi0DRQMZ++JLt9VLVEkT7G/zLQo7OUMYIXiIr7r08wo4bshI6H9geFlw
	 6ojnNpp6AS8Mw==
Subject: Re: [PATCH v2 2/2] NFSv4: reject id_resolver keys not requested by
 the idmapper
From: netdev-bot+sashiko@kernel.org
To: titouan.ameline@gmail.com
Cc: dhowells@redhat.com, jarkko@kernel.org, trondmy@kernel.org,
 anna@kernel.org, sfrench@us.ibm.com, jlayton@kernel.org, wang840925@gmail.com,
 bjschuma@netapp.com, bcodding@hammerspace.com, blum@kernel.org,
 tim.bird@sony.com, x-professor@outlook.com, keyrings@vger.kernel.org,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, nibi8z@proton.me,
 kuba@kernel.org
Date: Wed, 30 Dec 2026 20:01:59 +0000
Message-ID: <179866091951.2435140.927965135686024914@kernel.org>
In-Reply-To: <20261229001646.338502-2-titouan.ameline@gmail.com>
References: <20261229001646.338502-2-titouan.ameline@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

New issues:
- [Low] NFSv4: nfs_idmap_init() registers key type before setting
  id_resolver_cache

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the sibling
  id_legacy key type (key_type_id_resolver_legacy in fs/nfs/nfs4idmap.c)…
- [Medium] This problem wasn't introduced by this patch, but
  nfs_idmap_lookup_id() in fs/nfs/nfs4idmap.c parses a key payload as a…
- [Medium] This problem wasn't introduced by this patch, but
  nfs_idmap_get_key() in fs/nfs/nfs4idmap.c performs a non-atomic read-…

--

NFSv4: reject id_resolver keys not requested by the idmapper

This commit adds a ->vet_description() hook to the id_resolver key type so
that only callers running with the private id_resolver_cache credentials can
create such keys. Userspace request_key(2) and add_key(2) calls for this type
now fail with EPERM. The id_legacy key type is left unchanged.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index bc397110d977f..2728520d1f5e9 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c
> @@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
>  	return snprintf(buf, buflen, "%u", id);
>  }
>  
> +static int id_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() != id_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}
> +
>  static struct key_type key_type_id_resolver = {
>  	.name		= "id_resolver",
> +	.vet_description = id_resolver_vet_description,

[Severity: Low]
Can this read of id_resolver_cache race with the store in
nfs_idmap_init()?

nfs_idmap_init() registers the key type first and only sets the pointer
afterwards:

	ret = register_key_type(&key_type_id_resolver);
	...
	ret = register_key_type(&key_type_id_resolver_legacy);
	...
	cred->thread_keyring = keyring;
	cred->jit_keyring = KEY_REQKEY_DEFL_THREAD_KEYRING;
	id_resolver_cache = cred;

Once the first register_key_type() drops key_types_sem, key_type_lookup()
can find id_resolver. An add_key(2) or request_key(2) call from any task
can then reach id_resolver_vet_description() through key_alloc() while
nfs_idmap_init() is still running:

CPU1 nfs_idmap_init()             CPU2 add_key(2)
  register_key_type(id_resolver)
                                    key_type_lookup()
                                    key_alloc()
                                      id_resolver_vet_description()
                                        loads id_resolver_cache
  id_resolver_cache = cred

Both accesses are plain and nothing orders them, so KCSAN could report a
data race here when nfsv4 is loaded as a module. No key type callback
read id_resolver_cache before this patch, so the race is new.

The practical impact looks small. The pointer is only compared, never
dereferenced, and it is NULL until the store, so a userspace caller in
this window should still get -EPERM. The NFS client cannot issue
requests until register_nfs_version() runs, after nfs_idmap_init() has
returned.

Still, now that the hook depends on id_resolver_cache, would it make
sense to finish setting up cred and assign id_resolver_cache before
registering key_type_id_resolver? key_types_sem would then order the
store before any lookup that can find the type.

If you go that way, the error paths need some care. id_resolver_cache
would have to be reset to NULL when registration fails, and the keyring
must not be put twice once cred->thread_keyring owns the reference.

[Severity: High]
This is a pre-existing issue, but should key_type_id_resolver_legacy in
fs/nfs/nfs4idmap.c get the same hook?

The commit message says:

> The id_legacy type is left alone: it has its own ->request_key() and
> never runs /sbin/request-key.

That is accurate for the upcall, but does it cover id_legacy keys that were
planted beforehand with add_key(2)?

For example, a uid 0 task in init_user_ns, including container root with all
capabilities dropped, could run:

    add_key("id_legacy", "uid:alice@example.com", "0", 2,
            KEY_SPEC_USER_SESSION_KEYRING)

id_resolver_cache comes from prepare_kernel_cred(&init_task), which leaves
session_keyring NULL. search_cred_keyrings_rcu() in
security/keys/process_keys.c then falls back to the uid 0 user-session
keyring:

	/* or search the user-session keyring */
	else if ((user_session = get_user_session_keyring_rcu(cred))) {

nfs_idmap_request_key() requests id_legacy whenever the id_resolver request
fails, and it is the only type used when idmap->user_ns is not init_user_ns:

	if (IS_ERR(rkey)) {
		mutex_lock(&idmap->idmap_mutex);
		rkey = request_key_with_auxdata(&key_type_id_resolver_legacy,
						desc, NULL, "", 0, idmap);

If no valid id_legacy key is already in .id_resolver, wouldn't this find the
planted key, and nfs_idmap_get_key() then accept its payload as the mapping?

That would let the caller choose the uid or gid that nfs_map_name_to_uid()
and nfs_map_group_to_gid() report for a given name on the whole client.

Both types are requested under id_resolver_cache, so could
id_resolver_vet_description() be used for id_legacy as well?

>  	.preparse	= user_preparse,

[Severity: Medium]
This isn't a bug introduced by this patch, but can nfs_idmap_lookup_id() in
fs/nfs/nfs4idmap.c read past the end of id_str[] when the key payload is not
NUL-terminated?

user_preparse() accepts any blob of 1 to 32767 bytes, with no check for a
terminator. nfs_idmap_get_key() copies the payload by length only:

	ret = payload->datalen;
	if (ret > 0 && ret <= data_size)
		memcpy(data, payload->data, ret);

nfs_idmap_lookup_id() then parses the uninitialised 11-byte stack buffer as
a string:

	char id_str[NFS_UINT_MAXLEN];
	...
	data_size = nfs_idmap_get_key(name, namelen, type, id_str, NFS_UINT_MAXLEN, idmap);
	if (data_size <= 0) {
		ret = -EINVAL;
	} else {
		ret = kstrtol(id_str, 10, &id_long);

With a payload of exactly 11 decimal digits, the loop in
_parse_integer_limit() would continue beyond id_str[] until it meets a
non-digit. With a shorter payload that has no NUL, it would parse
uninitialised stack bytes.

The legacy rpc_pipefs downcall stores the NUL explicitly. An id_legacy key
added with add_key(2), or an id_resolver key instantiated by the request-key
helper, has no such guarantee.

Could the lookup reject payloads whose last byte is not NUL, or use a buffer
one byte larger and terminate it at data_size?

>  	.free_preparse	= user_free_preparse,
>  	.instantiate	= generic_key_instantiate,

[Severity: Medium]
This is a pre-existing issue, but can the permission update in
nfs_idmap_get_key() in fs/nfs/nfs4idmap.c overwrite a concurrent
keyctl(KEYCTL_SETPERM) on the same key?

The update is a non-atomic read-modify-write under rcu_read_lock() only:

	rcu_read_lock();
	rkey->perm |= KEY_USR_VIEW;

keyctl_setperm_key() in security/keys/keyctl.c writes the same field while
holding key->sem for write, which the NFS path never takes:

	down_write(&key->sem);
	...
		key->perm = perm;

Is this sequence possible when an ID lookup finds a key whose owner is
changing its permissions?

CPU1 nfs_idmap_get_key()          CPU2 keyctl_setperm_key()
  loads old rkey->perm
                                    down_write(&key->sem)
                                    key->perm = perm
                                    up_write(&key->sem)
                                    returns 0
  stores old perm | KEY_USR_VIEW

The new mask would be lost even though keyctl reported success.

Could the update be done under key->sem before entering the RCU section? It
might also be possible to drop it, since construct_alloc_key() and
__key_create_or_update() already set KEY_USR_VIEW by default.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229001646.338502-1-titouan.ameline%40gmail.com

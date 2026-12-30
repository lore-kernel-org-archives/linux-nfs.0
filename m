Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660917;
	b=NabkQJX6UBmmZxzmnlBqHI8HjVA8zos0ADk2RSfVKm/FnMXRbd7N7xX0EMfk8YBMqK/Y
	 LD8dvJHO6kJPGdz70uhYppVhhq7Kk+Yx51E5yldAXDg7mum0dpp6aaj5GvHMCLkN/Gg+E
	 EQ+HWfZqedFNO8GKpyXhVEmdjZfM+ArszBYqBkn5wN5xaGgepihB7UYDZ+1PvBEvSFq3j
	 Bf49uBMASkyndej5J6DuI+IL/iLltFvvbbq9LOPxtxCPhRfcAabw7PtQdskhiPfIcwvNF
	 k76LaIl7rSCOeOCRjh7bLqRqtSHRTu9zFCWoQJUJQ5x2IpiAIEtSwU3nOXchOvuJ9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HwOQUMEJSt38Q289mbjK0Rl8NEn8bS6OIXtFtVtysI4=;
	b=RvSzeqrMGT5HdZV9ON/vOfY7cWTBavV00TecVUYl1/YKH61eiZndxbzBrDzRvHW5SvSk
	 EifQ7A6/WHC5EmjAFEXANeBG22zdNAm3nBdsz5EWbJbjxTldEN49mAhvEnPZTm3jgwnYc
	 On4P+W24MBecqPLSA7qp21l93oveguoAXk8hlKIQf5jdPH9MoXJEjd3BahO6sAD1188p+
	 A2GFdiv69GqNL0n8VnSDqqOBlFwNM8h6ts8hQAY7Or23ktsvutbPXWEF7UTIdiblWd4fO
	 R9EpSLmuYfcktj35+ZpIXDTMa8DFlBZdraP5y68Q/UnLCXhlm81djvqsoqvWYbWlp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE5CWfxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF39606A68F;
	Wed, 30 Dec 2026 20:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE5CWfxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976CE1F000E4;
	Wed, 30 Dec 2026 20:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660917;
	bh=HwOQUMEJSt38Q289mbjK0Rl8NEn8bS6OIXtFtVtysI4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bE5CWfxUvFn+5gm2VrhdOIuZk2yHyQVFjW1wB2DVMDOdNZTYZm1mmfk/rZwm3auUq
	 Q9wpxg7hfBEIHAk4sK7B0l0dKN25R7U5pFKO50ZphapCr8Ey8AY/dynVXk/hmjyEyV
	 HcM5qKinulErGgBZ9nRe1ozyS48HSEEdXqG5+aPKzGWCp7cdPuHfXhTG+gCCuuFTPl
	 ynlLvwI2Emwniy2eqdl05Zc0XT7lFP4O4sP1tdERODWVfBJbdoBdIWBsHnB3isJX3v
	 vInkDOX2YUdSOwJGp0tH8FbhYvNTiFnPvl+o92hkavzet4xXglU2DVEhm2uY1TTplA
	 Oumt8JqB92R+Q==
Subject:
 Re: [PATCH 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
From: netdev-bot+sashiko@kernel.org
To: titouan.ameline@gmail.com
Cc: dhowells@redhat.com, jarkko@kernel.org, trondmy@kernel.org,
 anna@kernel.org, sfrench@us.ibm.com, jlayton@kernel.org, wang840925@gmail.com,
 bjschuma@netapp.com, bcodding@hammerspace.com, blum@kernel.org,
 tim.bird@sony.com, x-professor@outlook.com, keyrings@vger.kernel.org,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, nibi8z@proton.me,
 kuba@kernel.org
Date: Wed, 30 Dec 2026 20:01:56 +0000
Message-ID: <179866091621.2435140.7285365754015526788@kernel.org>
In-Reply-To: <20261229000331.333645-2-titouan.ameline@gmail.com>
References: <20261229000331.333645-2-titouan.ameline@gmail.com>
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

- [Low] The commit message for "NFSv4: reject id_resolver keys not
  requested by the idmapper" has no Signed-off-by from the author,…
- [Low] NFSv4: data race on id_resolver_cache during nfs_idmap_init()

--

NFSv4: reject id_resolver keys not requested by the idmapper

This commit adds a vet_description hook to the id_resolver key type so that
keys can only be created while running with the private id_resolver_cache
credentials. As a result, request_key(2) and add_key(2) calls from userspace
can no longer create id_resolver keys and fail with EPERM.

> Fixes: 955a857e0626 ("NFS: new idmapper")
> Reported-by: BINAND Nicolas <nibi8z@proton.me>

[Severity: Low]
This isn't a bug in the code, but should there be a Signed-off-by line here?

The trailer block of this commit message contains only the Fixes: and
Reported-by: tags, and no Signed-off-by: line appears anywhere else in the
message. Documentation/process/submitting-patches.rst requires one from the
developer submitting the patch before it can be applied.

The preceding patch, "keys, dns: reject dns_resolver keys not requested by
the kernel", appears to have the same omission. Could both be resent with the
sign-off added?

[ ... ]

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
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
>  	.preparse	= user_preparse,
>  	.free_preparse	= user_free_preparse,
>  	.instantiate	= generic_key_instantiate,

[Severity: Low]
Can this read of id_resolver_cache race with the store in
nfs_idmap_init()?

nfs_idmap_init() calls register_key_type(&key_type_id_resolver) first,
and only later does the plain assignment:

	id_resolver_cache = cred;

register_key_type() adds the type to key_types_list and drops
key_types_sem before returning. From then on, add_key(2) or
request_key(2) for an id_resolver key can reach
id_resolver_vet_description() through key_alloc(). That caller holds
key_types_sem for read, but the store is done without the semaphore and
after it was released, so nothing orders the two accesses and neither
one is marked.

The impact looks small. The window only exists while nfsv4 is being
initialized, for example at module load, and the pointer is compared but
never dereferenced. A caller that sees NULL just gets -EPERM, so the
check fails closed. It is still a data race that KCSAN could report, and
it is new with this patch because userspace could not reach a reader of
id_resolver_cache this early before.

Would it make sense to finish setting up cred and assign
id_resolver_cache before registering key_type_id_resolver, so that
key_types_sem publishes the initialized pointer? The error unwind would
then need to clear id_resolver_cache again. Alternatively, would
WRITE_ONCE() in nfs_idmap_init() and READ_ONCE() here be enough?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229000331.333645-1-titouan.ameline%40gmail.com

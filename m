Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211994;
	b=R1WB3QSTUi7nWKcQqpp8K+lj3ggWL/shcUb5atLpD/7D26xUn1tjCi09HCDy9do22ivJ
	 diNGMzSvsfTyujv0LNMNQp+aikFsqwuxNO3AYCjK57vSfHhS+bRgDAG+7wm0eLg49kutp
	 8zHdMqd+yXyXqIb/IxVx6f1A1Jb25m3JmzpRad69AUFrecz5Y7+HBFcED7dUJIyMPCsDn
	 DtEEe3LcUaS1y4yh7wPpgipAsU8ISj9SQshF3lkWq4g0PAFnXEttRryiERHIzCKVZJEWG
	 AV+uM9LMWG3GtpbrCGC+7p0qFAJ6MqOwf9tJNTXqYuyS+FhFRbPAhhoT5jpGB75kqnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211994;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kS932NK1KRkmbwV0LiVlJ93732d0PpePOhpeDHT/kiE=;
	b=jyY4wRbca+WWkg7jm0G0nf2qaU1i3TpsfkF6P9Iubj6pSQqf/DmzP0szX/aSOPFwidO8
	 YwyuYpxVrgQ7JJ/OqceYjqO43FVCFKFg5E+JJMjGk4DLeri5xgY5rsPBF938Pc07B9V/d
	 rxSZO+XpqMArBLjOlCwzlypjfdzBqFz8aHq9WynCPf6c+4JtOiHrdP5JTWaWs/0eOOipM
	 1GPAxNgL3rGZTjLsEcT9UdMLgu8dWjNBqjS162/KcFDl8W1XmRt8RmpEd1InD4dFa7CdA
	 fWCmBt26BDGsemPl5WuZOYQDDHWUtmH/kcondnpAyYCLdV2P/Xp73TRrSbV4VdYGPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxdUNudX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FBE606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 11:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxdUNudX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6481F00896;
	Wed,  2 Dec 2026 11:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211994;
	bh=kS932NK1KRkmbwV0LiVlJ93732d0PpePOhpeDHT/kiE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lxdUNudXWaLAqHWkrNu4nGW8TtjGN553IDnEYkOF8qvO88dazz5s2GG/NiZz8gzAf
	 jDAADvc6SarKuMkyt05BTMlqz96FESYnNPok0awOySIpbomqL7NRxywX51BqFqHfvE
	 uYKHls0DVE856CFc9j0mZDkhzCVgeZvne8RC1OmAq8xWQ2fcUD/5RT1iJU2o3iCMKD
	 HVLMWzUvaH8xw/C2pIWPNl/TR86FQpvTlKILsUoteTqT1yZ8IRfJEaxqW0Ad0AJD4C
	 XUTgFhLLLfWXW++3z86SnArXdyRAadJKKcxUWNSAgSD0hP4ZxtEvnvAhAUdBEyFuvP
	 rVYhMsibvIcug==
Message-ID: <4d9d1e51286d028de34259a54e33dd7fec3b59f0.camel@kernel.org>
Subject: Re: [PATCH] NFS: reject invalid decoded NFSACLs
From: Jeff Layton <jlayton@kernel.org>
To: Yeonsu Jung <victorr0618@gmail.com>, Chuck Lever <cel@kernel.org>, Trond
 Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 linux-nfs@vger.kernel.org, 	bobtobabz@gmail.com
Date: Wed, 02 Dec 2026 06:46:31 -0500
In-Reply-To: <20261201043238.562-1-victorr0618@gmail.com>
References: <20261201043238.562-1-victorr0618@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 13:32 +0900, Yeonsu Jung wrote:
> posix_acl_from_nfsacl() sorts decoded NFSACL entries and removes the
> extra mask entry used by Solaris, but it does not validate the resulting
> POSIX ACL. A malicious NFS server can therefore return an ACL that ends
> in ACL_GROUP and lacks the required ACL_MASK and ACL_OTHER entries.
>=20
> If that NFS mount is re-exported, NFSD can pass the invalid ACL to
> _posix_to_nfsv4_one(). Its group walk assumes that posix_acl_valid() has
> already succeeded, so it can read beyond the ACL and emit more than the
> 2 * a_count ACEs allocated by nfsd4_get_nfs4_acl(), causing a heap
> out-of-bounds write.
>=20
> Validate the ACL after sorting and applying the Solaris compatibility
> fix. Have the NFSD request decoders record validation failures as
> semantic errors so that invalid SETACL requests continue to receive the
> protocol's INVAL response instead of RPC GARBAGE_ARGS.
>=20
> Validated on the nfsd-testing base shown below with an x86-64 kernel
> built by GCC 13.3 with W=3D1, CONFIG_WERROR=3Dy, Generic KASAN, and lockd=
ep. A
> validation-only fixture on the unpatched kernel supplied a three-entry
> GROUP-tail ACL with extra backing entries. The NFSv4 ACL converter
> emitted eight ACEs into a six-ACE allocation, and KASAN reported a
> slab-out-of-bounds write.
>=20
> On the patched kernel, the malformed ACL returned -EINVAL, while a
> valid Solaris ACL normalized successfully. In two-VM re-export tests,
> both Solaris and extended named-group ACLs produced successful downstream
> NFSv4.1 GETACL responses; 64 malformed ACL replies were rejected in
> each run. Normal NFSv4.1 mount, read/write, and unmount tests passed.
> No KASAN, lockdep, Oops, or panic report occurred in the patched runs.
>=20
> The vulnerability research and validation were conducted by members of
> the Tobabz team as part of the Best of the Best 15th program.
>=20
> Fixes: b7fa0554cf1b ("[PATCH] NFS: Add support for NFSv3 ACLs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yeonsu Jung <victorr0618@gmail.com>
> ---
>  fs/nfs_common/nfsacl.c | 5 +++--
>  fs/nfsd/nfs2acl.c      | 4 +++-
>  fs/nfsd/nfs3acl.c      | 4 +++-
>  3 files changed, 9 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/nfs_common/nfsacl.c b/fs/nfs_common/nfsacl.c
> index cb43fa203a..25f450a9ef 100644
> --- a/fs/nfs_common/nfsacl.c
> +++ b/fs/nfs_common/nfsacl.c
> @@ -224,7 +224,8 @@ cmp_acl_entry(const void *x, const void *y)
>   * Sorts the entries into POSIX 1003.1e draft 17 order and removes the
>   * bogus ACL_MASK entry Solaris adds to a minimal ACL.
>   *
> - * Return: 0.  Always succeeds; a NULL @acl is a no-op.
> + * Return: 0 if @acl is valid, otherwise a negative error code. A NULL @=
acl
> + * is a no-op.
>   */
>  int
>  posix_acl_from_nfsacl(struct posix_acl *acl)
> @@ -260,7 +261,7 @@ posix_acl_from_nfsacl(struct posix_acl *acl)
>  				      sizeof(struct posix_acl_entry));
>  		acl->a_count =3D 3;
>  	}
> -	return 0;
> +	return posix_acl_valid(&init_user_ns, acl);
>  }
>  EXPORT_SYMBOL_GPL(posix_acl_from_nfsacl);
> =20
> diff --git a/fs/nfsd/nfs2acl.c b/fs/nfsd/nfs2acl.c
> index ed41fc6dbc..b9a5b5a94b 100644
> --- a/fs/nfsd/nfs2acl.c
> +++ b/fs/nfsd/nfs2acl.c
> @@ -695,7 +695,9 @@ bool nfs_acl2_secattr_decode_end(struct xdrgen_aggreg=
ate_cursor *c, bool ok)
>  	 */
>  	if (!ok || argp->invalid)
>  		return true;
> -	return posix_acl_from_nfsacl(acl) =3D=3D 0;
> +	if (posix_acl_from_nfsacl(acl))
> +		argp->invalid =3D true;
> +	return true;
>  }
> =20
>  /*
> diff --git a/fs/nfsd/nfs3acl.c b/fs/nfsd/nfs3acl.c
> index 50e5aee8b4..066397db9c 100644
> --- a/fs/nfsd/nfs3acl.c
> +++ b/fs/nfsd/nfs3acl.c
> @@ -570,7 +570,9 @@ bool nfs_acl3_secattr_decode_end(struct xdrgen_aggreg=
ate_cursor *c, bool ok)
>  	 */
>  	if (!ok || argp->invalid)
>  		return true;
> -	return posix_acl_from_nfsacl(acl) =3D=3D 0;
> +	if (posix_acl_from_nfsacl(acl))
> +		argp->invalid =3D true;
> +	return true;
>  }
> =20
>  /*
>=20
> base-commit: 36fd4049e3c2bb901118e11be63bf7a7922bea8c

Reviewed-by: Jeff Layton <jlayton@kernel.org>

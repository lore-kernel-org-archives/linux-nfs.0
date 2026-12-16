Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431424;
	b=xsZE15PSdT9twj4bM1d1XHlYPOxNQEQDFt1IdeBCsIHa9kn22jdSJjzd+OgqGikbAW5Q
	 REpyByugHTQDjTudVn9jDpoUIML0UF6H7g2QiIj4i6ceG7XnqwZ+p7A4Y2g9ML7SJ10vk
	 aTdTO2d3rr0SRilACmku2Fhxo8J2gCmWyVbak05HbQRDWexgdzJtWQEMAGj5uCZ/7Ub14
	 T9pT+v+ElxXlRIM2FPmOa/4ZznQrHoNjojwEn6QbLBl9fZnqmwOKWG0SzZ1dMCTLbFCcc
	 Vwm5TVH4204KNX50dCtJXgpOzMTD8MdMbZajv6FqyuwwNr+VC0BwHQ89Iplfe98x5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431424;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=T/7sHUA2/TJy+CFrrb6grtbyiaHPA5+lVCdQktuAuus=;
	b=4W0lPxmkbnRKnYbSHGUuv1JA88iZfsySw79CYGSoAdfUg0Hdm1K8lNrdOaTUrU1vwm51
	 svQC9Q3u1E78XvR/pZ39VKDHECzA3Rq/cxKdzq+u6UrkEvETeZ5C++M3MptEV7GX5uZnu
	 eKWlqUmnIj1iPmMhN9YdcoPbLh+fpofD88/5s+aBDP8vuYNl1zy/LxQDib9izAOcucDU0
	 4Acc6YGG4+D0Sjk6NxXdqhBJlLJ7ydLmXXhvjVgQisgwjbQLXnZKaKMu16vP6p1CycHuQ
	 piNsmXIhKjCFgMl18qyXtezUtr6ceawH8fr1+6hUM0lAmc/6BUjONyr1QtF9EzhtcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBRfNDyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF47606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 14:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBRfNDyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E251F00936;
	Wed, 16 Dec 2026 14:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431424;
	bh=T/7sHUA2/TJy+CFrrb6grtbyiaHPA5+lVCdQktuAuus=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EBRfNDyw8PhmjF+luSVLFduy5i1pNg8o+1CYa5xB8YVAZXcLVQNnb1H4SxUzXeIE7
	 rtyiA9wMb4R/h0Um9UdcGiYkpSZIS0bQYMRJspKjbwuEqY16ZqzAlPin8QnX0RdeZv
	 pyZ9alTn2NJceKq+U1N6VXsrrIZoEFJ+IXYpX8OqEfJvIKh4MAIFfaLq5w+ySX6WIc
	 UD/ykPHx6UAYjvSHOo+T+2bkmLR0XiOjwMkMoGexM/+kgk+r024975ldrshIJcXSFq
	 S+j2jXi8VDCNAdE+Rr5+aMc8BpqcceC6DSauNuMEF+87Y31UzCkcPOiqKfZDKKf04y
	 Z3l/p/6MIpiXA==
Message-ID: <4621a6d94de36220a9accc2855069ca63f8b7204.camel@kernel.org>
Subject: Re: [PATCH v4 1/2] nfsd: return GDD4_UNAVAIL on permission denial
 in nfsd4_get_dir_delegation()
From: Jeff Layton <jlayton@kernel.org>
To: Dominik Maier <dmnk@google.com>, Chuck Lever <cel@kernel.org>, NeilBrown
	 <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo
	 <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dmnk+artist@google.com
Date: Wed, 16 Dec 2026 09:30:20 -0500
In-Reply-To: <20261216135204.22245-2-dmnk@google.com>
References: <20261216135204.22245-1-dmnk@google.com>
	 <20261216135204.22245-2-dmnk@google.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 14:52 +0100, Dominik Maier wrote:
> Failing a directory delegation request with access denied aborts the
> entire NFSv4 COMPOUND and breaks client stat() on search-only (mode
> 0711) directories or when an LSM or fanotify denies the open with
> -EPERM.
>=20
> The Linux NFS client places GET_DIR_DELEGATION before GETATTR in one
> COMPOUND and does not expect NFS4ERR_ACCESS or NFS4ERR_PERM from the
> delegation step.
>=20
> Jump to a shared out_unavail label returning NFS4_OK with GDD4_UNAVAIL
> on nfserr_acces and nfserr_perm so the trailing GETATTR still runs.
> Return other errors such as non-directory or stale filehandles directly.
>=20
> Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
> Cc: stable@vger.kernel.org
> Suggested-by: Chuck Lever <cel@kernel.org>
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
>  fs/nfsd/nfs4proc.c | 32 ++++++++++++++++++--------------
>  1 file changed, 18 insertions(+), 14 deletions(-)
>=20
> diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
> index 4b433794e6dc..f6f33cd8b1c5 100644
> --- a/fs/nfsd/nfs4proc.c
> +++ b/fs/nfsd/nfs4proc.c
> @@ -2952,6 +2952,8 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
>  =09__be32 status;
> =20
>  =09status =3D nfsd_file_acquire_dir(rqstp, &cstate->current_fh, &nf);
> +=09if (status =3D=3D nfserr_acces || status =3D=3D nfserr_perm)
> +=09=09goto out_unavail;
>  =09if (status !=3D nfs_ok)
>  =09=09return status;
> =20
> @@ -2970,6 +2972,21 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
> =20
>  =09gdd->gddr_notification[0] =3D requested & SUPPORTED_NOTIFY_MASK;
> =20
> +=09dd =3D nfsd_get_dir_deleg(cstate, gdd, nf);
> +=09nfsd_file_put(nf);
> +=09if (IS_ERR(dd))
> +=09=09goto out_unavail;
> +
> +=09gdd->gddrnf_status =3D GDD4_OK;
> +=09memcpy(&gdd->gddr_stateid, &dd->dl_stid.sc_stateid, sizeof(gdd->gddr_=
stateid));
> +=09gdd->gddr_child_attributes[0] =3D dd->dl_child_attrs[0];
> +=09gdd->gddr_child_attributes[1] =3D dd->dl_child_attrs[1];
> +=09gdd->gddr_dir_attributes[0] =3D dd->dl_dir_attrs[0];
> +=09gdd->gddr_dir_attributes[1] =3D dd->dl_dir_attrs[1];
> +=09nfs4_put_stid(&dd->dl_stid);
> +=09return nfs_ok;
> +
> +out_unavail:
>  =09/*
>  =09 * RFC 8881, section 18.39.3 says:
>  =09 *
> @@ -2982,20 +2999,7 @@ nfsd4_get_dir_delegation(struct svc_rqst *rqstp,
>  =09 * return NFS4_OK with a non-fatal status of GDD4_UNAVAIL in this
>  =09 * situation.
>  =09 */
> -=09dd =3D nfsd_get_dir_deleg(cstate, gdd, nf);
> -=09nfsd_file_put(nf);
> -=09if (IS_ERR(dd)) {
> -=09=09gdd->gddrnf_status =3D GDD4_UNAVAIL;
> -=09=09return nfs_ok;
> -=09}
> -
> -=09gdd->gddrnf_status =3D GDD4_OK;
> -=09memcpy(&gdd->gddr_stateid, &dd->dl_stid.sc_stateid, sizeof(gdd->gddr_=
stateid));
> -=09gdd->gddr_child_attributes[0] =3D dd->dl_child_attrs[0];
> -=09gdd->gddr_child_attributes[1] =3D dd->dl_child_attrs[1];
> -=09gdd->gddr_dir_attributes[0] =3D dd->dl_dir_attrs[0];
> -=09gdd->gddr_dir_attributes[1] =3D dd->dl_dir_attrs[1];
> -=09nfs4_put_stid(&dd->dl_stid);
> +=09gdd->gddrnf_status =3D GDD4_UNAVAIL;
>  =09return nfs_ok;
>  }
> =20

Reviewed-by: Jeff Layton <jlayton@kernel.org>

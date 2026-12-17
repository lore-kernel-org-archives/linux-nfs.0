Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528850;
	b=JZjhu770qlzt0qMwq2pTdsfRej7fyxKrhElbaNsW0Q9gbdqPO+p4K2B5oj3FSdWKLPaE
	 4TYUx7g8ncNuv9XuSlCSP26kYybVeNolrMlqtseKfoOz8B2pBbE8RxvvLntIWyIj7It7F
	 j9bAfhOp5H8wU71Fw2SJEt+GLLynxliXiM7H6UYW7hRSvilES2nf+t+dKk1KTPAmhQUqv
	 S5LPQNZVhSZYX70PpYjj9vi+vLh5oumkIyYZPOsVUde2DKgeuANv0rzyJjjMmNXhV/M0V
	 sDWjvb8Lzt55tDNjSq3BlgTz/kzwicFuhE5FgR0of+tYcTR0edFqRIfbJQT0rUOE3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528850;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=H47p+XmNqlai6CQ7Cs30dv60JV/qXFvKdJDONklaIwc=;
	b=eD8SV7CTqisWWZWTK88bPbXoayoQB0TA123xnE+JwxmbGIeIAxIPWzbWwJbF/pnheYBQ
	 00ue4QCWqpl9x8+dQEN+bZHDU/Au9DzJ01/T+ccYw48K98ZoTZzIQBv+li6pyxc5P8G+v
	 7iEwYGgHsKw/uighjiHoIQKt9Q56PfuLEhLA99zsttIwROs3DABcPfoXiH7CYFR96GA+4
	 ABvjKpiwT5JRiwlnne10ATjGdvuoLt02/ad7KA4lZc9bI1OMt6R2LkOLlYiwgN1BVNlWY
	 FBECb2dvRKZ+gWPTzfWjF1oNkbv0FkI2u1y2uZHt9qskMtXAqE/l1tqYrF1H296hl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zv6RHbzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1341D606A31D;
	Thu, 17 Dec 2026 17:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zv6RHbzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC3C1F000D9;
	Thu, 17 Dec 2026 17:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528849;
	bh=H47p+XmNqlai6CQ7Cs30dv60JV/qXFvKdJDONklaIwc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zv6RHbzSdJF/3TyPd2KFJO+QIjHYji2SiXVbM/yudt/uZNX4TFpcIi/mLqNBA9SJr
	 MTPkMbgWhxWhkDcc+u5/01+u0V+U0W+endJs2x7ig1e1mZ54kiiYUK+Mbg/yLF3lRO
	 t3/AzYqnWmh4X6WGGREUYixWyBHeSaQb6nh7OHMBlgW5z4LSwkeadpGj71uPE+nn4N
	 kHCcwk1fOHBs0BeqNkeeHC8j/ho3XB0Y7HgjZo8GMZdzUbQ1LJwLWIojdBXmYseQYS
	 ec47e5nYwVQoWVzoTfv9wxKYxbfj2xN3863Rz7P1T5khVT3DgV0LiLVWYqbIiWPJzc
	 gHhb3o4CI8pjg==
Message-ID: <19443e5bf4b3c9c6d03d75f29ee8a472a03979ca.camel@kernel.org>
Subject: Re: [PATCH] nfs: account for folio support in nfs writeback
 congestion
From: Jeff Layton <jlayton@kernel.org>
To: Gary Kim <gakim@janestreet.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker
	 <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Christoph Hellwig <hch@lst.de>, Eric Hagberg
	 <ehagberg@janestreet.com>, stable@vger.kernel.org, Tim Menninger
	 <tmenninger@everpuredata.com>
Date: Thu, 17 Dec 2026 12:34:07 -0500
In-Reply-To: <20261217163125.1923680-1-gakim@janestreet.com>
References: <20261217163125.1923680-1-gakim@janestreet.com>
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

On Thu, 2026-12-17 at 11:31 -0500, Gary Kim wrote:
> NFS_CONGESTION_ON_THRESH and NFS_CONGESTION_OFF_THRESH are expressed in
> pages, but with NFS regular files now using large folios,
> nfs_folio_set_writeback() and nfs_folio_end_writeback() adjust
> nfss->writeback by one per folio.
>=20
> This can cause the effective limit on data under writeback to be higher
> than intended before setting write_congested. For instance, with 2M
> folios and a 4K page size, write_congested requires up to 512x more
> pages before triggering (128G instead of 256M). When writing a lot of
> files summing up to ~100G, this can delay the flush from a close() and
> cause it to block for minutes.
>=20
> Account for folio_nr_pages() so the threshold works as intended.
>=20
> Fixes: 49b29a573da8 ("nfs: add support for large folios")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Gary Kim <gakim@janestreet.com>
> ---
> I noticed that this issue is also addressed in Jeff Layton
> <jlayton@kernel.org>'s patch series
> (https://lore.kernel.org/all/20261211-nfs-write-congestion-v2-6-decc926ca=
54e@kernel.org/),
> but on top of a larger refactor of the write congestion code.
>=20

I'm hoping to resend that tomorrow. I've had some test rig snafus that
have made it take longer than necessary.

> I'm hoping this is a more easily backportable version of the fix for
> current stable kernels.
>=20
>  fs/nfs/write.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/nfs/write.c b/fs/nfs/write.c
> index 0b42d31f7a75..d583061419d9 100644
> --- a/fs/nfs/write.c
> +++ b/fs/nfs/write.c
> @@ -286,18 +286,21 @@ int nfs_congestion_kb;
>  static void nfs_folio_set_writeback(struct folio *folio)
>  {
>  =09struct nfs_server *nfss =3D NFS_SERVER(folio->mapping->host);
> +=09long nr =3D folio_nr_pages(folio);
> =20
>  =09folio_start_writeback(folio);
> -=09if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRE=
SH)
> +=09if (atomic_long_add_return(nr, &nfss->writeback) >
> +=09    NFS_CONGESTION_ON_THRESH)
>  =09=09nfss->write_congested =3D 1;
>  }
> =20
>  static void nfs_folio_end_writeback(struct folio *folio)
>  {
>  =09struct nfs_server *nfss =3D NFS_SERVER(folio->mapping->host);
> +=09long nr =3D folio_nr_pages(folio);
> =20
>  =09folio_end_writeback_no_dropbehind(folio);
> -=09if (atomic_long_dec_return(&nfss->writeback) <
> +=09if (atomic_long_sub_return(nr, &nfss->writeback) <
>  =09    NFS_CONGESTION_OFF_THRESH) {
>  =09=09nfss->write_congested =3D 0;
>  =09=09wake_up_all(&nfss->write_congestion_wait);

Tim sent basically the same patch Friday last week. My set is taking a
bit longer than I hoped, but I'm getting there. If it helps you guys we
could take Tim's patch in first and I can base my series on top.

Trond/Anna, let us know if that's what you'd prefer.

Thanks,
--=20
Jeff Layton <jlayton@kernel.org>

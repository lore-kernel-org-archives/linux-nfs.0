Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746163;
	b=UXe5ejxZYqn4OyxSSf+PblXK+TA7q+JcKTsqawEmQESJlGUUCuinsju+E8vvC7FaFFTD
	 XRKsT4c+p4HnPF2TdXv/fVH1PI5wqrW/prOO5ZsfHtfxN+HPF96zI4cVD32Q51q5jIaeL
	 mLrfbFEgIjsKYmoDbp3ovLMTsrVfvN4CPIeoKwPKAusOfyRNkCEAgWsED9dsQI2zcnEge
	 3W+EuOkBkVWaxi/FgoCMzsb/0lPm6klD2ePOzUirIA7dcHxVo7pEagi9nhc4Y6nrcgdMY
	 5vs8S9bbFp2v9qKT/VYFRKWvumMthE1YeZ2yEugSElZaD2JuX5UtcwqamUBhPzRekQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746163;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GmsLat2Acjf5i4VRrvelXAMXCkY/7/pPI3jsJ14+/H0=;
	b=mf7Wi8mNP5M1Ez28uz6kpmGu/v+KoWqn8Mbj/DHMqDnM27mqlcPOtXFh6F0AX4RgjLve
	 NqPT3Goki3hBep+4sb/qwTx1ZpMqLC5aHH/w6pqn3mF2z2LYlm+GMf8+esc3PpLEH2If6
	 2lmeU7eilWUd0MQLORAeKsnBwXR1g+s2QoNnrmtXLMxrWlYxM+whyS262R67tv20PqmTJ
	 JwV7ZU2sTZg243d+WpZ9uZk4Dxm26wKaA7BCJ0FazU/izzngzAWM5Cn3GjazwckXE5A7+
	 Vv8l/YA5VkMOJCU+ux/gpvMWiB0S/rBz5NYuFlQGrVMgMcdfegb8ec8VOCXD4td2laQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vw4cPctU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62468606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vw4cPctU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BD721F0092B;
	Tue,  8 Dec 2026 16:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746163;
	bh=GmsLat2Acjf5i4VRrvelXAMXCkY/7/pPI3jsJ14+/H0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vw4cPctUTPu7dq/ElOezM+rJUtQRgdaBo05IR3niBYtTv/cVNud5tgc16vbndPyYS
	 padwmeSvJJDZAYBXO4lN15sD+pEg3DWI3EEnbdH9F7f1Rt62tZT51Dcy/WwaVXGV8g
	 +dIKuDIX8eAR+zKZFWkpcvfMi/OqXlSv+QMLpQ3VUodL3/iPicrnD28SUzdcGcEkY3
	 JohnRVCvLrihFpQR5dIMn7EpAUeVAbrFjaDuWsN4N9U+zakpovJEiN2Ran+yUZDYl4
	 pLTlxcxqXmBp8MAxX+IFHksvtc4AnLAeXfMUR2EIhMMBxZ8NZ/JTrQYxMSj8IGsW7u
	 x/ZBJiTftyYyw==
Message-ID: <147279047c9acbb64c6e4d395013d3089af44f4f.camel@kernel.org>
Subject: Re: [PATCH] NFS: fall back to RPC when LOCALIO can't start an I/O
From: Jeff Layton <jlayton@kernel.org>
To: Benjamin Coddington <ben.coddington@hammerspace.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Mike Snitzer <snitzer@kernel.org>, NeilBrown <neil@brown.name>,
 linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 11:09:16 -0500
In-Reply-To: <242363F1-64AF-4DB7-AE91-41CA06F741D2@hammerspace.com>
References: <20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org>
	 <242363F1-64AF-4DB7-AE91-41CA06F741D2@hammerspace.com>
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

On Tue, 2026-12-08 at 10:37 -0500, Benjamin Coddington wrote:
> On 7 Dec 2026, at 11:03, Jeff Layton wrote:
>=20
> > When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
> > without completing the header or putting the nfsd_file. Since commit
> > e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
> > happens on a GFP_NOIO allocation failure for a WRITE, or when the local
> > file has no read_iter or write_iter.
>=20
> There aren't any exportable filesystems without read_iter or write_iter
> in-tree, but if there were taking that path would previously turn off
> LOCALIO for the whole client.
>=20
> >=20
> > nfs_generic_pg_pgios() records the error in pg_error, but by then
> > nfs_generic_pgio() has moved the requests to hdr->pages, so error
> > cleanup finds nothing to clean up. The flexfiles callers ignore the
> > return value. Either way the header leaks, with its requests still
> > locked and its folios under writeback, and anything that waits on that
> > writeback hangs. A header with a zero byte count leaks in the same way
> > through the early "return 0".
> >=20
> > The RPC path is still available, and nfs_initiate_pgio() has already
> > set up the RPC task.
>=20
> ^^ hmm.. technically no - but it has created the RPC task setup data!
>=20
> > Have nfs_local_doio() put the nfsd_file and return
> > -EAGAIN when it can't start the I/O, and have nfs_initiate_pgio() send
> > the header over the wire in that case. This covers the MDS path and
> > flexfiles; the files layout driver never uses LOCALIO.
> >=20
> > Fixes: e43e9a3a3d66 ("nfs/localio: refactor iocb initialization")
> > Fixes: 70ba381e1a43 ("nfs: add LOCALIO support")
> > Signed-off-by: Jeff Layton <jlayton@kernel.org>
> > ---
>=20
> Looks pretty good -- I have a comment down below inline, but as-is:
>=20
> Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
>=20
> ...
> > diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
> > index c76c32a33be5..88944a210bec 100644
> > --- a/fs/nfs/pagelist.c
> > +++ b/fs/nfs/pagelist.c
> > @@ -809,9 +809,14 @@ int nfs_initiate_pgio(struct rpc_clnt *clnt, struc=
t nfs_pgio_header *hdr,
> >  		hdr->args.count,
> >  		(unsigned long long)hdr->args.offset);
> >=20
> > -	if (localio)
> > -		return nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
> > -				      localio, hdr, call_ops);
> > +	if (localio) {
> > +		int ret =3D nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
> > +					 localio, hdr, call_ops);
> > +
> > +		/* Not started locally: send it over the wire instead */
> > +		if (ret !=3D -EAGAIN)
> > +			return ret;
>=20
> An UNSTABLE WRITE that takes this fallback gets nfsd's real write
> verifier, but the COMMIT that follows will usually go through
> nfs_local_commit(), since the local file still opens fine, and that
> returns the client-side cl_nfssvc_boot verifier from
> nfs_set_local_verifier().  nfs_commit_release_pages() sees the
> mismatch and redirties the pages, so the data is written twice, on a
> machine that just failed a GFP_NOIO allocation.
>=20
> Could/should we transform the write to NFS_FILE_SYNC for this case?
>=20
> Ben

Good catch.

The COMMIT re-decides LOCALIO on its own, so after the fallback it will
usually go local and come back with cl_nfssvc_boot instead of nfsd's
verifier, and the pages get written twice. Making the fallback WRITE
NFS_FILE_SYNC avoids that, and it costs less anyway: one stable WRITE
instead of WRITE + COMMIT + rewrite. I'll make that change for the next
version.

It turns out that some of the later patches in the delegation handling
series that I'm working on require this patch, so what I think I'll do
is just subsume this patch into that series when I post it. (hopefully
soon!)

Thanks!
--=20
Jeff Layton <jlayton@kernel.org>

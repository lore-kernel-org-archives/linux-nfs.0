Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345927;
	b=zH5DcRE+K035zLZv9TbOow0GjLLO7w7roOy/EwfD6yh8hmHYdVgXp8vZhzlVCpxieP51
	 tcHNM/hD6p3JyTowyKRvd42XI+1/4YALPRG2chaobLyRADKNrWSCwoWVArP/rGWPQSe31
	 2fWm2QhT3hm2TF6wD7enggrevkCL1TUw8+UiYva3etszfMrek9XeHEau9PKG6jUs7DXZ2
	 kW0gP2usBQxXhBWll5sU2HpIBbTPRCDz7ZesysJvK8wdiYW0e7PrDn74tqxUMDkPBd6Pb
	 MvyDR96wBHIrIKbiFMraqA/eVtcb1i4DB8BRH55+9PeX4T+c3m8uKVeB8kHMq7h6bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345927;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/lJKSFb2+c67/6LW2O4Y6h7LpJb+iIXJlbyc//3Ozis=;
	b=pL/fPzp3FEfv34//9hYzPcaEdBWmsqZXc8h2yMgKYwQyxI78kvKCqnT0tEM8m2upT1LP
	 mbgiB0QX2nYKKctTECefXjpUiEW7DPeHTAhTJCoGNJ3O28J5Tw8xyXzF5pUXTv1i80cRS
	 yj+PNjXv8q+n60YyWy5jy0w6Bz72wPiemNy2XQwmOMhudR+/nWk8H5ErhsoGFImaW4cwc
	 hxbXJoEELst/B42gAvGHr1E3H+v4QKzgNNu3JN5VLwBaQhzNWNLMm1CL25C1lh0MU2b17
	 8I4Oyir2OIKXsfoWI++OuT4D2s51kLn3XJTd3DhPkdO21Z53ogoTSCqZCFrfinwLAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEg0N9sm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD8D606A321;
	Tue, 15 Dec 2026 14:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEg0N9sm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59561F01565;
	Tue, 15 Dec 2026 14:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345926;
	bh=/lJKSFb2+c67/6LW2O4Y6h7LpJb+iIXJlbyc//3Ozis=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jEg0N9smcdY+bM+iT7oRXGEragM6D4HQwhph3Y4YXiaJkNUUslhINg1Ban6+6J8AB
	 xRq9C2Kn0sm7dtgv27DsEaisMTQqOxIeloKnzA7bFAdCyyls6GGOYFufjgqYm8e21A
	 cXuG5WKpFFaTTya3/qaMr4Fz5DlX2AbzMjEYWAK33WF9qH/uD+Bww8ty92j3yqXeze
	 dXcDBlFNUJmQQOiivDF+kfH8btdFmiS09yVc3E4CZOtO2q7wBEHZYwYnhAie2XYwI9
	 fJwcGhraOCcCK6NuSu8QB/abH5zmoEmDEh/GVxwk5jKsYFqt/EMsSyxHDOsufaw3Ib
	 I2nQWUNcIWeCQ==
Message-ID: <7951dffe2d584a916aa28cb2feb4fb132f56629f.camel@kernel.org>
Subject: Re: [PATCH v2 07/23] NFS: throttle writeback in the writepages
 loop, for all sync modes
From: Jeff Layton <jlayton@kernel.org>
To: Tim Menninger <tmenninger@everpuredata.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, Sagi Grimberg
 <sagi@grimberg.me>, 	linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
Date: Tue, 15 Dec 2026 09:45:23 -0500
In-Reply-To: <179728209130.3021263.18311408426546464086.b4-review@b4>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
	 <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
	 <179728209130.3021263.18311408426546464086.b4-review@b4>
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

On Mon, 2026-12-14 at 21:01 +0000, Tim Menninger wrote:
> > @@ -754,20 +809,55 @@ int nfs_writepages(struct address_space *mapping,=
 struct writeback_control *wbc)
> > =C2=A0=09=09nfs_pageio_init_write(&pgio, inode, priority, false,
> > =C2=A0=09=09=09=09      &nfs_async_write_completion_ops);
> > =C2=A0=09=09pgio.pg_io_completion =3D ioc;
> > +=09=09pgio.pg_throttle =3D 1;
> > =C2=A0=09=09while ((folio =3D writeback_iter(mapping, wbc, folio, &err)=
)) {
> > =C2=A0=09=09=09err =3D nfs_do_writepage(folio, wbc, &pgio);
> > =C2=A0=09=09=09folio_unlock(folio);
> > +=09=09=09if (!pgio.pg_congested_clp)
> > +=09=09=09=09continue;
> > +=09=09=09/*
> > +=09=09=09 * Throttle before sending more. On a fatal signal,
> > +=09=09=09 * stop waiting and let writeback_iter() see the
> > +=09=09=09 * error so that it releases its folio batch.
> > +=09=09=09 */
> > +=09=09=09if (err || killed) {
>=20
> A tracepoint here and at the final send below, with the reason, would
> make the cases where a congested client doesn't throttle the writer
> visible: here, a fatal signal or a writeback error; at the final send,
> integrity writeback (the eager-write gap below); and from 09/23, an
> nfs_flush_nowait() context.
>=20
> > +=09=09=09=09nfs_pageio_clear_congested(&pgio);
> > +=09=09=09=09continue;
> > +=09=09=09}
> > +=09=09=09err =3D nfs_writepages_throttle(&pgio);
> > +=09=09=09if (err =3D=3D -ERESTARTSYS)
> > +=09=09=09=09killed =3D true;
> > =C2=A0=09=09}
> > =C2=A0=09=09pgio.pg_error =3D 0;
> > =C2=A0=09=09nfs_pageio_complete(&pgio);
> > +=09=09/*
> > +=09=09 * The last WRITE may have gone to a congested client too. In
> > +=09=09 * background writeback, wait for that here: otherwise a
> > +=09=09 * flusher working through small files, each sent in a single
> > +=09=09 * WRITE from here, would never wait. Integrity writeback goes
> > +=09=09 * on to wait for its own WRITEs, so don't make it wait for
> > +=09=09 * other files' as well. Nor wait if the final send failed,
> > +=09=09 * just as nfs_writepages_throttle() doesn't.
> > +=09=09 */
> > +=09=09if (pgio.pg_congested_clp && wbc->sync_mode =3D=3D WB_SYNC_NONE =
&&
> > +=09=09    !killed && !pgio.pg_error &&
> > +=09=09    nfs_pageio_wait_congested(&pgio))
> > +=09=09=09killed =3D true;
> > +=09=09nfs_pageio_clear_congested(&pgio);
>=20
> I think write=3Deager gets past the new limit here. nfs_file_write()
> calls filemap_fdatawrite_range() over just the bytes it wrote, which
> is WB_SYNC_ALL. For a write() of up to wsize, the request is still in
> the descriptor when writeback_iter() runs out, so it goes out from the
> final nfs_pageio_complete(). pg_congested_clp then gets set, but this
> check is WB_SYNC_NONE only, so the writer returns without waiting.
> "Integrity writeback goes on to wait for its own WRITEs" holds for
> fsync/close, but not here: the eager caller doesn't wait at all.
>=20
> I applied the series to v7.4-rc6 (it applied cleanly) and ran buffered
> writers with nconnect=3D16, write=3Deager and nfs_congestion_kb=3D262144:
>=20
> =C2=A0=C2=A0- NFSv4.1 flexfiles, 16 threads x 4 GiB, 1 MiB seq: up to 49.=
8 GB
> =C2=A0=C2=A0=C2=A0=C2=A0under writeback, WRITE queue time 1.7 s per op, c=
lose() p50 3.7 s
> =C2=A0=C2=A0=C2=A0=C2=A0(3.5 s without the series). The DS accepted 1 MiB=
 WRITEs, so each
> =C2=A0=C2=A0=C2=A0=C2=A0write() was a single RPC: 65,536 WRITEs for 64 Gi=
B.
> =C2=A0=C2=A0- NFSv4.1 flexfiles, 96 threads, 64 KiB random: ~1.8 GB in wr=
iteback
> =C2=A0=C2=A0=C2=A0=C2=A0throughout, about 7x nfs_congestion_kb.
> =C2=A0=C2=A0- knfsd export rate-limited to ~470 MB/s (no pNFS), 16 thread=
s x
> =C2=A0=C2=A0=C2=A0=C2=A01 GiB, 1 MiB seq: writeback grew steadily to 15.9=
 GB, WRITE queue
> =C2=A0=C2=A0=C2=A0=C2=A0time 5.0 s.
>=20
> At scale, this shows up as close() waiting behind tens of GB of other
> files' WRITEs, sometimes for over 120 s.
>=20
> Two ways I can see to close it. One is to throttle in the eager path
> of nfs_file_write() after filemap_fdatawrite_range(); nfs_end_io_write()
> has already run there, so no inode locks are held. The other is to
> mark eager flushes on the wbc and let them take this wait as well. A
> local version of the first, on the old per-folio counter, kept close()
> under ~1.5 s at ~470 MB/s and above, with goodput within ~1%. Against
> a 12 MB/s server close() still took ~20 s, since 256 MB is about 20 s
> of WRITEs there.

I'm reworking this and the results look better now with eager mode.
Claude said I should pass this along:

  "meminfo Writeback isn't the right metric for this.   =20
  Even after the fix, Writeback still reaches 13-15 GB. Since 5.8, pages   =
   =20
  waiting for a COMMIT count as NR_WRITEBACK, and eager writeback never    =
   =20
  schedules a COMMIT until close() or fsync(). So every byte stays in Write=
back
  until then, on stock as well. His "49.8 GB under writeback" includes thos=
e  =20
  pages: our before run peaked at 49.4 GB of Writeback, 43.9 GB of it WRITE=
s in
  flight. The throttle bounds the WRITE queue, which is what caused the    =
   =20
  close() latency."

--=20
Jeff Layton <jlayton@kernel.org>

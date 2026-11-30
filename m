Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079033;
	b=bY7NHqf7Czw0n1Mgzi7D6qH7Ph6g5v2oiEXOirEk1U2XvGdGZFr3DNcyJnCUrZRD11Un
	 qUaeAxEVwFZtXwxp0eyiHnSDZVrnefm3ftxLQ7iLDTJneGRm6Sdeba20Qy0Ba4eW+AzHn
	 HFJFnXRKmLtjq73df2hPYSKsX7oU1jjP/KToiVZDVV7hOV7DnsUMXxipKORC+zFoUx99V
	 +eAtw6r/LapMTsrD2wP2QITIb0IAoaEouU4c1gKxH7Vo8L7qiApFMO3ExbKml8ecRHIA+
	 9AR3DWSLLT7nhZ+PxG5CrazNmSCcZaBUthwpHJrRP/+xDzyRF8oFejLUABCCkzskU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=DkIH9bYCIiHMXjvHHHIZTM1NjPMMd3gyIh+j5oVRsFk=;
	b=WnrubgRYWkLJ7RUiV9XrKxXrzxt4FuAEPYxWESKeRuGc7E6o4fLi6h154MZ4BO4OT1Ee
	 gUDZB0yBzR+UA5/GMuYvQEWkcmsv63BwCuJCKMczXSe6iRGP67k2d1fWa4QUXcAerI4wY
	 +6ZGolvRR18fwTxY4OmI2kktu8V0x4a/roeZRtap2qSpKQNcyUBma6Fw3v3fqmE9J23+y
	 /KkJjzSoi/IWMi3kNUaZbkR56lT8I91eAYn0rsigUxbNa1jUV8mfN/CFjqWcTEV+1m4AR
	 Gg/YzkWYfJuEbqBxM6NtPkUTwnGr82wJxcu526nTUJajBi7CCHPH5x+wiUgSzksEtBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="lGxUX2/d";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U3epT9vc;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BCC606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=lGxUX2/d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U3epT9vc
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id AE29CEC5743
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 17:50:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 17:50:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm3; t=
	1796079031; x=1796165431; bh=DkIH9bYCIiHMXjvHHHIZTM1NjPMMd3gyIh+
	j5oVRsFk=; b=lGxUX2/d2pTY53Pfazb1/iuQoOzODWQa+eZb3VqrDWaDYRYIpk6
	SJpKricswAmc03U6g/JGJq462q2eqP45XsKNOvGsGGeXYsBNyfadhxo/JwUzwaLB
	RClcIOhHrUqDPrFaAu+ylIHGBcGZOfGiK6VOoCgyfjVBXPUdZZkV06lh+eFajJ9W
	2JDZ80soIaYnzfBuFGZqZMalHYoUePNdBUe5PR8uGa1g0+xdlkWy8RWrJu3xp829
	zcevoVPMqkvbY3/Q6vdbUR4AF47oJRnm03uv2e+UTWZ0aMvY9tnKx92ulz19cTMq
	QwB5IxRHhugZSRDcjm8/5NQLPDnSdxOk+ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796079031; x=
	1796165431; bh=DkIH9bYCIiHMXjvHHHIZTM1NjPMMd3gyIh+j5oVRsFk=; b=U
	3epT9vcHaMSuB/3TgV84GML91jhuswFU6Z4QoO+DAq9XkSr/8s+ZUKKnWRg5fS87
	8s9PGYcBkKFHeJdn6UCOCVwg1F8m001W/Pflg61uisHpAXTtXePAT9nG9OIW8srz
	beEmbgEUOeDDtBx1aRFWa3/JDoIKzfN88mQHWJUFAxxfNAG8YyEPpIinoBmVt+mZ
	3IGXOra96wHC758t30OVCwwBp1M4iV3w2/RAy3uGFWVXXHS5meaN/VZtjVWivjXL
	EdO4ZGbJdqfwWulHs0DH2pJUrtTSFkS8dqb+kV2VLS1+IeeBqGS0rqiTsHtzr7XK
	rdfyfAMUyeRAJh8VPMJ9g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796079031; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hKu0z7C20/Gt+gpmiBYdLRGr6wOyodx7aOKLXZHPa+VgJ9n
	eN/AkcrWISY7QB/pP71wrj46AQjeeDJQ3yv35fb6AnAh36J6FEMEyCWwVe6kNgM1
	6N8LB+W5issazEHPBgJazPBXpbFvH6UG952DIjn8L9AmJ8uyWb62Utrx6waXGFtf
	LXWvG10KpsTFVD3o/f5ixVTPX9k23LRru49V3Lf/o10uSLF57o4ZXX3xlIK+MmfP
	YpPmMfsq97TDT331N/tm0b5R6dfE/pC1otXm+JXjk4yLnxkMXqMqlJ0Qx0sOzMJR
	ShKQ8+5cdzYayQcEDo5QpJAQug+THqX19gqauXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:4tipnhDgeDdIqpEYuenQvZESsm9wHSZGxY3+D7r8RyA=:6++oI25wZo4zaNph66jpcundWEN6YSsq+JxVMkxKeDs=;
X-ME-Sender: <xms:t_0Na8bVv0DIP5K6ecBw7mXTUqw1odF3oQRnFghd0ru-4ZelSNoIHQ>
    <xme:t_0Na-TPcs3w5_IjLJLxZjxlzhzZVz0wK2WNY1aEpS9qX7Ecg9hwN3AHqZAfieJsR
    PNz5Z1WoZABAtYApqbSwlOurV98dhwzQ5gZHG44jm0EuJYQTcEK>
X-ME-Received: <xmr:t_0Na_Tu66EhBNHmdTkQjFId7rxZsG-ZDMUhvqf9ZkRpx62WKp7RNe3PpSMWVVq_Im1hmaWwQU3fzXCKquTVWEY_Wq2FtBg>
X-ME-Proxy-Cause: dmFkZTGFdHkyQflFGpmPFrHPOfw1yhDz3gZMCD7Skv2ETKeaR12vFTCzjur23/xswvEr0M
    2HZT16vHLS2ywpFn633j8i3HE4Si44kXb9HhIRSiMumyz1ZmLcG0SqmCBAqQgN4W8OZrDV
    pU8m5e3iAMM/9kIbm/K7u507nJJeNA3A3O6SQEZCIWoaLlilB3tzeLOB+vJxSBN6nvczN6
    7vnHF/u5OUxhD6zKmxWUGrRkVlQCGiHVnHKP3AnQIiUFJz6mNsQT2e5SEOrl8YYIY3/EgO
    NjMSNrArrZewc+kDrqXcFTzJnOWjRy6rjVXjoyg/DsopfCmnKsU87m6M2AE7erkU9mWii+
    sm8Ootzxg64TuzHWgivrH6TO8BJjuFUpf/CWnCxN6SjBCJ5j2HgA2b/HIRxVpbOMSjQqKu
    zKPo2lwSEhtyam2BQhjEsAKMrwUFWn1ejzRFyKYrh7LPTbkD3RZpyy7Zgqr1zVbWNuzXgQ
    LMWN6pBBYEdi/vEeDSxKkHQzwDAi8OQZVI1jij4ZGhP1qh63S0he2RKjn/eB6wzIeRd0rJ
    4yeANPI5FTgY806uMcffGMKKFv3sOLzPsyrM1l/n7vmRrH6p2RWnZ774CNFymUS6VNz+z0
    HjQHJx5FPbQQC6HT3Em3kr23aXnxCNr+h9vLFEdipQOnJIiJyWdS9jNSJskw
X-ME-Proxy: <xmx:t_0NayQgtVCWY2oEuMhuXg39c2r9rLQqGuxolhh6cBuQjFkllfPaGg>
    <xmx:t_0Na07ERCZFOcpkwjDw5JcZOrxLDdog4oyhE4Mra7lQlYZrzIlTdQ>
    <xmx:t_0Na-0CirP4iT8UTfzb-IEcBffmrEdAUsbZBemzjRq1Bsd9Gy7LCg>
    <xmx:t_0Na_B0Gf-l9kXFKVQ3LT_MGCypNEMbT_8vj2swP6fXDTIBakvVcw>
    <xmx:t_0Na9tHWBWr--xAV9PCvzQph78vUxkfRc_ipZ2RXn_c3ONZI6Y9TOoU>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 17:50:29 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: NeilBrown <neilb@ownmail.net>
To: "Trond Myklebust" <trondmy@gmail.com>
Cc: anna@kernel.org, jlayton@kernel.org, jonathan.flynn@hammerspace.com,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH v5 1/8] nfs: fix open-blocking with d_fsdata
In-reply-to: <b14739c1767a8d0643efdb46c49c0731695290ce.camel@gmail.com>
References: <20261109005504.1804605-2-neilb@ownmail.net>
  <b14739c1767a8d0643efdb46c49c0731695290ce.camel@gmail.com>
Date: Tue, 01 Dec 2026 09:50:25 +1100
Message-id: <179607902562.34864.3120471938333088598@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Mon, 30 Nov 2026, Trond Myklebust wrote:
> On Mon, 09 Nov 2026 11:52:30 +1100, NeilBrown <neilb@ownmail.net>
> wrote:
> > Fixes: 99bc9f2eb3f7 ("NFS: add barriers when testing for
> NFS_FSDATA_BLOCKED")
>=20
> Is this the commit that opened the RCU-walk hole?  Before commit
> 3c59366c207e ("NFS: don't unhash dentry during unlink/rename"),
> nfs_unlink() unhashed the dentry under ->d_lock, and __d_drop() already
> did the write_seqcount_invalidate() that this patch adds.  3c59366c207e
> replaced the __d_drop() with NFS_FSDATA_BLOCKED, and 99bc9f2eb3f7 only
> added the barriers.  Shouldn't this be
>=20
>   Fixes: 3c59366c207e ("NFS: don't unhash dentry during unlink/rename")

Agreed.

>=20
> [ ... ]
>=20
> > + /* This load must follow the load of ->d_seq matching
> > + * block_revalidate() which writes ->d_fsdata before writing
> > + * ->d_seq.
> > + */
> > + if (smp_load_acquire(&dentry->d_fsdata) =3D=3D NFS_FSDATA_BLOCKED)
>=20
> An acquire orders this load before the accesses that follow it, not
> after the earlier ->d_seq load.  That ordering already comes from
> __d_lookup_rcu(), whose raw_seqcount_begin() is itself an acquire for a
> seqcount_spinlock_t, and from the read_seqcount_retry() in
> lookup_fast().  What the acquire does here is pair with the
> store_release_wake_up() in unblock_revalidate().  Could the comment say
> that instead?
>=20
> [ ... ]
>=20
> > wait_var_event(&dentry->d_fsdata,
> > - smp_load_acquire(&dentry->d_fsdata)
> > - !=3D NFS_FSDATA_BLOCKED);
> > + dentry->d_fsdata !=3D NFS_FSDATA_BLOCKED);
>=20
> The changelog says the acquire isn't needed here because "->d_lock
> provides all needed sequencing".  That covers seeing
> NFS_FSDATA_BLOCKED, but unblock_revalidate() doesn't take ->d_lock:
>=20
> static void unblock_revalidate(struct dentry *dentry)
> {
>  store_release_wake_up(&dentry->d_fsdata, NULL);
> }
>=20
> When the condition is already true on the first check, wait_var_event()
> returns without any barrier, so the release has nothing to pair with.
> That is why the wait_var_event() kernel-doc asks for smp_load_acquire()
> in the condition.
>=20
> On an NFSv3 mount with nocto, this looks possible:
>=20
> CPU1 (unlink)                        CPU2 (ref-walk open)
> nfs_unlink()
>   spin_lock(&dentry->d_lock)
>   block_revalidate()
>   spin_unlock(&dentry->d_lock)
>                                      lookup_fast()
>                                        __d_lookup()  /* d_count++ */
>   nfs_safe_remove()
>     nfs3_proc_remove()
>       nfs_drop_nlink()  /* i_nlink =3D 0 */
>   unblock_revalidate()
>                                        nfs_lookup_revalidate()
>                                          wait_var_event() sees NULL
>                                          nfs_lookup_verify_inode()
>=20
> With nocto, nfs_lookup_verify_inode() decides on i_nlink alone. Without
> the acquire, CPU2 can see NULL together with the directory verifier
> from before the REMOVE and i_nlink =3D=3D 1, and keep the dentry, so the
> open succeeds on a file the server has already removed, without a
> sillyrename. With the acquire, seeing NULL means seeing i_nlink =3D=3D 0,
> and the dentry is invalidated.
>=20
> Should the ref-walk branch keep smp_load_acquire()?

Thanks a lot for the detailed explanation.
My reason for removing the smp_load_acquire() were incoherent.
With these changes the code looks more consistent

	if (flags & LOOKUP_RCU) {
		/* acquire barrier matches release in unblock_revalidate(). */
		if (smp_load_acquire(&dentry->d_fsdata) =3D=3D NFS_FSDATA_BLOCKED)
			return -ECHILD;
	} else {
		/* Wait for unlink to complete - see unblock_revalidate() */
		wait_var_event(&dentry->d_fsdata,
			       smp_load_acquire(&dentry->d_fsdata)
			       !=3D NFS_FSDATA_BLOCKED);
	}

which is an extra encouragement.

Thanks,
NeilBrown


>=20
> [ ... ]
>=20
> On Sun, Nov 08, 2026 07:55 PM, NeilBrown <neilb@ownmail.net> wrote:
> > From: NeilBrown <neil@brown.name>
> >=20
> > The logic described in block_revalidate() that ->d_lock must be taken
> > in
> > lookup_open() missed the fact that sometimes lookup_open() isn't
> > called.
> >=20
> > If open_last_lookups() is called while still in RCU-walk and
> > lookup_fast() finds a dentry, it does not take ->d_lock or increment
> > d_count() before calling d_revalidate() - only afterwards.
> >=20
> > So on that path d_count() can be incremented and the file opened
> > *after*
> > nfs_unlink() has checked d_count() and set NFS_FSDATA_BLOCKED.=C2=A0 So an
> > application could have the file open when it is unlinked on the
> > server.
> >=20
> > To fix this we need block_revalidate() to ensure the RCU-walk path
> > is blocked as well. This is easily done with
> > =C2=A0 write_seqcount_invalidate(&dentry->d_seq);
> > *after* setting ->d_fsdata.
> >=20
> > legitimize_path() will increment d_count() and then check d_seq.=C2=A0 The
> > write_seqcount_invalidate() call will cause that check to fail if
> > nfs_unlink() has already seen d_count() being only 1.=C2=A0 So the RCU-
> > walk
> > will fail with -ECHILD and it will be retried as a ref-walk.=C2=A0 This
> > requires that in RCU-walk, ->d_fsdata is loaded *after*
> > read_seqcount_begin() loaded ->d_seq, so smp_load_acquire() is needed
> > in the LOOKUP_RCU branch of __nfs_lookup_revalidate().=C2=A0 It is not
> > needed in the other branch and ->d_lock provides all needed
> > sequencing.
> >=20
> > Co-developed-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
> > Signed-off-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
> > Fixes: 99bc9f2eb3f7 ("NFS: add barriers when testing for
> > NFS_FSDATA_BLOCKED")
> > Signed-off-by: NeilBrown <neil@brown.name>
> > ---
> > =C2=A0fs/nfs/dir.c | 33 +++++++++++++++++++++++++--------
> > =C2=A01 file changed, 25 insertions(+), 8 deletions(-)
> >=20
> > diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
> > index 08a940e63152..cee2d1dbb84a 100644
> > --- a/fs/nfs/dir.c
> > +++ b/fs/nfs/dir.c
> > @@ -1832,13 +1832,16 @@ static int
> > =C2=A0__nfs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
> > =C2=A0{
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (flags & LOOKUP_RCU) {
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dentry->d_fsd=
ata =3D=3D NFS_FSDATA_BLOCKED)
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* This load must=
 follow the load of ->d_seq matching
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * block_revalida=
te() which writes ->d_fsdata before
> > writing
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * ->d_seq.
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (smp_load_acqu=
ire(&dentry->d_fsdata) =3D=3D
> > NFS_FSDATA_BLOCKED)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 return -ECHILD;
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Wait for unlin=
k to complete - see
> > unblock_revalidate() */
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 wait_var_event(&d=
entry->d_fsdata,
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 smp_load_acquire(&dentry->d_fsdata)
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D NFS_FSDATA_BLOCKED);
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dentry->d_fsdata !=3D
> > NFS_FSDATA_BLOCKED);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;
> > =C2=A0}
> > @@ -1856,15 +1859,29 @@ static void block_revalidate(struct dentry
> > *dentry)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* old devname - just in case */
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 kfree(dentry->d_fsdata);
> >=20
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0dentry->d_fsdata =3D NFS_FSDATA_BLOCKED;
> > +
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Any new reference that could lead to an op=
en
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * will take ->d_lock in lookup_open() -> d_l=
ookup().
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Holding this lock ensures we cannot race w=
ith
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * __nfs_lookup_revalidate() and removes and =
need
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * for further barriers.
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * will either:
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 - take ->d_lock in lookup_open() -> =
d_lookup() or
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 - will check d_seq in legitimize_pat=
h() or similar
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 =C2=A0 after taking the reference.
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Holding this lock and invalidating ->d_seq=
 *after*
> > recording
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * NFS_FSDATA_BLOCKED ensures we cannot race =
with
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * __nfs_lookup_revalidate().
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * If __nfs_lookup_revalidate() doesn't see
> > NFS_FSDATA_BLOCKED then:
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * In the ref-walk case - d_lookup() will hav=
e incremented
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * d_count() before we check it.
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * In the RCU-walk case - ->d_seq must have b=
een sampled
> > before
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * we call write_seqcount_invalidate() below =
(because it was
> > sampled
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * before we set NFS_FSDATA_BLOCKED) so d_cou=
nt() will have
> > been
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * incremented or the d_seq check will fail in
> > legitimize_path()
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * (or both).
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 lockdep_assert_held(&dentry->d_lock);
> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0write_seqcount_invalidate(&dentry->d_seq);
> >=20
> > -=C2=A0 =C2=A0 =C2=A0 =C2=A0dentry->d_fsdata =3D NFS_FSDATA_BLOCKED;
> > =C2=A0}
> >=20
> > =C2=A0static void unblock_revalidate(struct dentry *dentry)
> >=20
> > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> > --=20
> > 2.50.0.107.gf914562f5916.dirty
> >=20
>=20
> --=20
> Trond Myklebust
> Linux NFS client maintainer, Hammerspace
> trondmy@kernel.org, trond.myklebust@hammerspace.com
>=20


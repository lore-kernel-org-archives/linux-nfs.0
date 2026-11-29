Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994596;
	b=MMApZtwasxF2LOC+8tqnE0EwUJencnwTPMVvfwfe8cbHLYWr/R8EX95kvRupaWtF1jBD
	 vMN+sA40WuYZ2lvUfCdeSE8XZPxPO5kxyd0Q5PQU6XNxfNneWQZaSp9ALhGQrdN/v3QGi
	 hlLs9XkYdpZkxOuAgdebV16cponXqHZqlZGr0BlScQpDJoXgxWfLhEqcdZeo9wJfelIc8
	 p3hYIbq0SLpmXZzPlswi0jJlqKY6ufQRlZlISzMFjIi+Pwcqv3JZDFb8qJ7FeK/vupy8V
	 B9Ty5SGRyfT2tvMwjjLRG4hgkre+UYb5MDoJxqrZ0bPiGabaki4CNd+EjUoAlH9hk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7wpLS0fzpjfb1aXCJRUb9GM2XYLgcqNpcTSwsuwOuXU=;
	b=NSCxxhMWi0aUDM5pd7gZyhYLDx0/7YtgdE5F2MptsGtXoSUDXwPBRcAcD4F9nQzVOSvD
	 O66UCziT2kTarGCOAc7ypOJEITSCK9ivUPSpvqiSyW0yuMpvH1VcGQ7YcQNys6ZJr26Aa
	 ZfV40t53XExiiAbvvXpkiUxMueLFALFjT/fvoezMQ5Jqbg0yPdwMlhH0noHg2LDY0JAd4
	 uiyq5XvfsdSxxXpqDVPLUM6TNnpXxVEjRZbpkXDjq4PcD2X3wj2yY6725Iy0QWG6jQKtX
	 +1ksn2Ggpjnx/zJGtUttTj2TI8MciZf5JzXkYXbOLTjAfHYNXuI6qXEC3XpEIMo41SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EXH2L/ou";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A71606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 23:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A71606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXH2L/ou
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so9121063eaf.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 15:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994595; x=1796599395; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7wpLS0fzpjfb1aXCJRUb9GM2XYLgcqNpcTSwsuwOuXU=;
        b=EXH2L/ouYnLEksAmvx3u6cgy1356uVz+kV1WUCr7AKtLftbF8b1nFufH+8f/N7zfTZ
         rlaUEmDWI3591AZ5FP6j4TNWL155hpFR/A1wSWkpQZYMPgIEG40knopgriUpfD1c/7+g
         PAuMAgtUkqCWgdwjn292mNdQRBM5QFJbqowA5XkR0xyWTX0jQieB9DOajXA0rlFfaaSk
         nUDmncjqNdEMga1I3Vz2oc/gqJF+cVFN7Gt3gbzYBUHDcyVdf6NBlkW8QjeUgWYfRe3V
         IeUp03r4eB65o5qwf1KJA48lWs7rW0eHO0gP9l6ai6p2Ti8rjYp6yImXknxiKLz/KudD
         Jvmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994595; x=1796599395;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wpLS0fzpjfb1aXCJRUb9GM2XYLgcqNpcTSwsuwOuXU=;
        b=GAVZW5Vh1dIHkVamCRmeBjlgWRYGmel1O/am6L9kGmnpElAAGDQIp7R/BZiwo2HjCm
         U95O0QzuXfDWNFUexyHP1v84U3iAHs8E2UUsTiQvzSycKweghUEVW0pGbgbJ0XkmrV5M
         Tm/o+AaXgVTVDhhZ5vUEC0OzFhZssi3sGjIO51DSgT7+v5/ReMafCJNj/0WRtf98JEP+
         QsVvqw6rt8cJbAiH0R3fEMxSydT0LY47ny7ijrEe02t1FvpqrALYXGCFAeUYZQDS+p9j
         pAFuZQgxkI38WK1WiaVzXex5YhY+VHjtM0TIytWDq5F7w5CRt1Rd9+1omtcQ3+6zWYWj
         syYg==
X-Forwarded-Encrypted: i=1; AL+hErFTBdf+q7285JZl3pPgbTYEO3ZN+4UBAUzswqFw1P6b6XaoOnkeQOPag5odCcsCTcYG5qywhkDcnx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NopCJdnHBIvCqKNtTla8JFqt0PqYpo6ZjmYu2Ptw4B/xYiQSr
	qYwjqrAcT4be54D2phpj5owSolj1Ncdq8FzWTJvUQ8F0KPz6zOS/whhtLAjwxZU=
X-Gm-Gg: AZFdTZe6tTgnda8OaTRnR41a0pf34+G6lHu2AgUcNMPwP7stFLwoIzzPozTw3L/cX6s
	gQG4a5iEEOcDxgpUj+BZgdcs7EIuieTRygf3IOjvKT0p/Mq19TAs77QSdzOw2GP7ELhbxgcjdmP
	eBudftJt/I2Vbs/1JavUdY9+hI+XUupvcnUcaTUd9Q3fjYJ2/gBTEhyaHSclvFaha6/+W9QcJGb
	YVdotmVbk7NSkt6TQTfXGCQ7r69XmyooVlEQy5/Leql1BNeLtb85pciFz3fY7tGEz2mIxZvAZIc
	Ya/oWsYrVreoInE8hZpEL3kNhHV26TEKQLNFkJ6Gx3mWmimza6fhmHAY6pODAKXWiDTbDylDf+D
	mlVDje5tdUm/iPYIs+aPVv97FQ7oomnwJep6tbVDGIcK3cB7tabzRCXeycE96eobm4ErmcphH0A
	h24BUrnsoJt2iZv3BJfm/hnXYCcECU4QZ1J4LqpER5e0o2Le1N7BvBN5SEFgpN2PV7lfn1CRVv0
	ds118JJjw//kx3JYap5JmBL3dGYC/TCjRVc+fstuQ3tli/2wkXrRA6FO084zAhymZSgDoYAP7wj
	YIACpvlkfaGGsf0q15JtXtdfjrf9BFUB4uVaRTj0djePEHRC41ZVzP5ohJPauh587yC/V1ao8Oa
	uw8AdZh8Ap4znBcuv5XahzcsY6XUAYKDfwzFmCJE4mMiuHt1JuqDTlIwEahZdmvNw3ImHxzcdlG
	hTXxj3ygxEFr5h2BL/ndtzVxB9Tli7Or2jnQ==
X-Received: by 2002:a05:6820:4a19:b0:71a:ea6a:4f64 with SMTP id 006d021491bc7-71b394eff5cmr22705559eaf.50.1795994594805;
        Sun, 29 Nov 2026 15:23:14 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b37ea818bsm21933463eaf.1.2026.11.29.15.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:23:14 -0800 (PST)
Message-ID: <b14739c1767a8d0643efdb46c49c0731695290ce.camel@gmail.com>
Subject: Re: [PATCH v5 1/8] nfs: fix open-blocking with d_fsdata
From: Trond Myklebust <trondmy@gmail.com>
To: neilb@ownmail.net
Cc: anna@kernel.org, jlayton@kernel.org, jonathan.flynn@hammerspace.com, 
	linux-nfs@vger.kernel.org
Date: Sun, 29 Nov 2026 18:23:12 -0500
In-Reply-To: <20261109005504.1804605-2-neilb@ownmail.net>
References: <20261109005504.1804605-2-neilb@ownmail.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 09 Nov 2026 11:52:30 +1100, NeilBrown <neilb@ownmail.net>
wrote:
> Fixes: 99bc9f2eb3f7 ("NFS: add barriers when testing for
NFS_FSDATA_BLOCKED")

Is this the commit that opened the RCU-walk hole?  Before commit
3c59366c207e ("NFS: don't unhash dentry during unlink/rename"),
nfs_unlink() unhashed the dentry under ->d_lock, and __d_drop() already
did the write_seqcount_invalidate() that this patch adds.  3c59366c207e
replaced the __d_drop() with NFS_FSDATA_BLOCKED, and 99bc9f2eb3f7 only
added the barriers.  Shouldn't this be

  Fixes: 3c59366c207e ("NFS: don't unhash dentry during unlink/rename")

[ ... ]

> + /* This load must follow the load of ->d_seq matching
> + * block_revalidate() which writes ->d_fsdata before writing
> + * ->d_seq.
> + */
> + if (smp_load_acquire(&dentry->d_fsdata) =3D=3D NFS_FSDATA_BLOCKED)

An acquire orders this load before the accesses that follow it, not
after the earlier ->d_seq load.  That ordering already comes from
__d_lookup_rcu(), whose raw_seqcount_begin() is itself an acquire for a
seqcount_spinlock_t, and from the read_seqcount_retry() in
lookup_fast().  What the acquire does here is pair with the
store_release_wake_up() in unblock_revalidate().  Could the comment say
that instead?

[ ... ]

> wait_var_event(&dentry->d_fsdata,
> - smp_load_acquire(&dentry->d_fsdata)
> - !=3D NFS_FSDATA_BLOCKED);
> + dentry->d_fsdata !=3D NFS_FSDATA_BLOCKED);

The changelog says the acquire isn't needed here because "->d_lock
provides all needed sequencing".  That covers seeing
NFS_FSDATA_BLOCKED, but unblock_revalidate() doesn't take ->d_lock:

static void unblock_revalidate(struct dentry *dentry)
{
 store_release_wake_up(&dentry->d_fsdata, NULL);
}

When the condition is already true on the first check, wait_var_event()
returns without any barrier, so the release has nothing to pair with.
That is why the wait_var_event() kernel-doc asks for smp_load_acquire()
in the condition.

On an NFSv3 mount with nocto, this looks possible:

CPU1 (unlink)                        CPU2 (ref-walk open)
nfs_unlink()
  spin_lock(&dentry->d_lock)
  block_revalidate()
  spin_unlock(&dentry->d_lock)
                                     lookup_fast()
                                       __d_lookup()  /* d_count++ */
  nfs_safe_remove()
    nfs3_proc_remove()
      nfs_drop_nlink()  /* i_nlink =3D 0 */
  unblock_revalidate()
                                       nfs_lookup_revalidate()
                                         wait_var_event() sees NULL
                                         nfs_lookup_verify_inode()

With nocto, nfs_lookup_verify_inode() decides on i_nlink alone. Without
the acquire, CPU2 can see NULL together with the directory verifier
from before the REMOVE and i_nlink =3D=3D 1, and keep the dentry, so the
open succeeds on a file the server has already removed, without a
sillyrename. With the acquire, seeing NULL means seeing i_nlink =3D=3D 0,
and the dentry is invalidated.

Should the ref-walk branch keep smp_load_acquire()?

[ ... ]

On Sun, Nov 08, 2026 07:55 PM, NeilBrown <neilb@ownmail.net> wrote:
> From: NeilBrown <neil@brown.name>
>=20
> The logic described in block_revalidate() that ->d_lock must be taken
> in
> lookup_open() missed the fact that sometimes lookup_open() isn't
> called.
>=20
> If open_last_lookups() is called while still in RCU-walk and
> lookup_fast() finds a dentry, it does not take ->d_lock or increment
> d_count() before calling d_revalidate() - only afterwards.
>=20
> So on that path d_count() can be incremented and the file opened
> *after*
> nfs_unlink() has checked d_count() and set NFS_FSDATA_BLOCKED.=C2=A0 So a=
n
> application could have the file open when it is unlinked on the
> server.
>=20
> To fix this we need block_revalidate() to ensure the RCU-walk path
> is blocked as well. This is easily done with
> =C2=A0 write_seqcount_invalidate(&dentry->d_seq);
> *after* setting ->d_fsdata.
>=20
> legitimize_path() will increment d_count() and then check d_seq.=C2=A0 Th=
e
> write_seqcount_invalidate() call will cause that check to fail if
> nfs_unlink() has already seen d_count() being only 1.=C2=A0 So the RCU-
> walk
> will fail with -ECHILD and it will be retried as a ref-walk.=C2=A0 This
> requires that in RCU-walk, ->d_fsdata is loaded *after*
> read_seqcount_begin() loaded ->d_seq, so smp_load_acquire() is needed
> in the LOOKUP_RCU branch of __nfs_lookup_revalidate().=C2=A0 It is not
> needed in the other branch and ->d_lock provides all needed
> sequencing.
>=20
> Co-developed-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
> Signed-off-by: Jonathan Flynn <jonathan.flynn@hammerspace.com>
> Fixes: 99bc9f2eb3f7 ("NFS: add barriers when testing for
> NFS_FSDATA_BLOCKED")
> Signed-off-by: NeilBrown <neil@brown.name>
> ---
> =C2=A0fs/nfs/dir.c | 33 +++++++++++++++++++++++++--------
> =C2=A01 file changed, 25 insertions(+), 8 deletions(-)
>=20
> diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
> index 08a940e63152..cee2d1dbb84a 100644
> --- a/fs/nfs/dir.c
> +++ b/fs/nfs/dir.c
> @@ -1832,13 +1832,16 @@ static int
> =C2=A0__nfs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
> =C2=A0{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (flags & LOOKUP_RCU) {
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dentry->d_fsd=
ata =3D=3D NFS_FSDATA_BLOCKED)
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* This load must=
 follow the load of ->d_seq matching
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * block_revalida=
te() which writes ->d_fsdata before
> writing
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * ->d_seq.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (smp_load_acqu=
ire(&dentry->d_fsdata) =3D=3D
> NFS_FSDATA_BLOCKED)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 return -ECHILD;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Wait for unlin=
k to complete - see
> unblock_revalidate() */
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 wait_var_event(&d=
entry->d_fsdata,
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 smp_load_acquire(&dentry->d_fsdata)
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D NFS_FSDATA_BLOCKED);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dentry->d_fsdata !=3D
> NFS_FSDATA_BLOCKED);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;
> =C2=A0}
> @@ -1856,15 +1859,29 @@ static void block_revalidate(struct dentry
> *dentry)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* old devname - just in case */
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 kfree(dentry->d_fsdata);
>=20
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0dentry->d_fsdata =3D NFS_FSDATA_BLOCKED;
> +
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Any new reference that could lead to an op=
en
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * will take ->d_lock in lookup_open() -> d_l=
ookup().
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Holding this lock ensures we cannot race w=
ith
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * __nfs_lookup_revalidate() and removes and =
need
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 * for further barriers.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * will either:
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 - take ->d_lock in lookup_open() -> =
d_lookup() or
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 - will check d_seq in legitimize_pat=
h() or similar
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *=C2=A0 =C2=A0 after taking the reference.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 *
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * Holding this lock and invalidating ->d_seq=
 *after*
> recording
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * NFS_FSDATA_BLOCKED ensures we cannot race =
with
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * __nfs_lookup_revalidate().
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * If __nfs_lookup_revalidate() doesn't see
> NFS_FSDATA_BLOCKED then:
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * In the ref-walk case - d_lookup() will hav=
e incremented
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * d_count() before we check it.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * In the RCU-walk case - ->d_seq must have b=
een sampled
> before
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * we call write_seqcount_invalidate() below =
(because it was
> sampled
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * before we set NFS_FSDATA_BLOCKED) so d_cou=
nt() will have
> been
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * incremented or the d_seq check will fail i=
n
> legitimize_path()
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 * (or both).
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 lockdep_assert_held(&dentry->d_lock);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0write_seqcount_invalidate(&dentry->d_seq);
>=20
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0dentry->d_fsdata =3D NFS_FSDATA_BLOCKED;
> =C2=A0}
>=20
> =C2=A0static void unblock_revalidate(struct dentry *dentry)
>=20
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> --=20
> 2.50.0.107.gf914562f5916.dirty
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com

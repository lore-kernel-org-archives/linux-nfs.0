Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395026;
	b=UOzNXhb26pBThJ9k38a7lhgDpKWp3V0FF6NHjDPE1qmHBkuWSl3fAT2r3ZUwASRpdY6w
	 qdmC4HAkTKk7aqnyZMA/efEQg9Pp4obxBRkVouNXpIYFzOv8OTd7Gb4zXxT7i6Qqrc+hL
	 +Fp8Qau4pFlVdi9jJ6awjBZSOh3ZGIhwFvnvx3qGJkykJULSIj+SUEsWjP+JCSADkjvHr
	 YtJEtOxtiV50/7/ziTJufORavfbKulB1x+UvHQgxihdBy4uT37e+VLGfts4S3nAU1WwBK
	 1c99QxKk0w9jxeNRyaWFNWq770FMhXmawXBnZO+RQFXf2N2nw2I3rcaJVOoKaA4gcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395026;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=59FM7KO6XnD3C4AelqBXCNjSYah9X8NThPKrGx+XXiE=;
	b=qAM9p3gCFVmPIybpqoeLnTBCjBRT1J8A9jfhxu5rJWZODdxKDLyd/jjtqAx0agzD39fm
	 qzCmM+QpUSdsv8W60FCaLsddhq4QqTDFK0VHvLCOtqJL/qsBpKvbnr09NpR5v1rf/PpFe
	 IBbKIhn20M1Hual4XvIyaWRASp6leT1bSRhTmuQgyQkYiW0jpz0hm376Zb9AXMT0evYWF
	 5NTC2go7u6dUSXakuvD90ijnBlKg6zDzSqL4vx897kUDizxWXFHRD158Im7MTKLgETO5C
	 Wi9jL/LrknkZ7UgAMUkU+IvcFwGdbY+zSBYW/gFZbB9u1MzRwC2rbSmj5aRc+1p1lWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGfXOLxy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DE3606A33E;
	Fri,  4 Dec 2026 14:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGfXOLxy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44A11F0092C;
	Fri,  4 Dec 2026 14:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395026;
	bh=59FM7KO6XnD3C4AelqBXCNjSYah9X8NThPKrGx+XXiE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hGfXOLxycHX8kFTJEDOKr72r9iMRhjUNA3ehfXmsOK4yHMlsr/O6UdKyCnz0vl3eK
	 xyeMlcl/hAU9H4NTg+NekPVw1OSVQtLpIb2DUWN5y/tyRKDSOPKC8IKvFX5gMJ3cly
	 Bg/6SPEVqZxMacnAusdYp3kyRnjh5b3w5JrC9m+Cys/7XQDtEeyQFpXyNjlx5AUhQ1
	 QyBAo7E1amO0HHlhVh5gTLzsPkyHHp+fpUzeqr0ZA+SxIq4ZdQx/2zmhe1z4uCTMzR
	 glEHp18C4p5hzMj1A4daLfb2LMdDxyXuA4/Uj+j7i2m2FE+HNOYPwwsdrP4obKm5kv
	 7/55ZGyjdyhdg==
Message-ID: <8aaf64f519e700d47a44da56e054ebe7beeaf094.camel@kernel.org>
Subject: Re: [PATCH 6.12.y 0/4] Backport for "NLM/NFSD: Fix lock
 notifications for async-capable"
From: Jeff Layton <jlayton@kernel.org>
To: Salvatore Bonaccorso <carnil@debian.org>, Julien Leclerc
	 <julien.leclerc@saatchi.fr>
Cc: linux-nfs@vger.kernel.org, 1153524@bugs.debian.org, Chuck Lever	
 <chuck.lever@oracle.com>, regressions@lists.linux.dev,
 stable@vger.kernel.org
Date: Fri, 04 Dec 2026 09:37:00 -0500
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

On Fri, 2026-12-04 at 15:20 +0100, Salvatore Bonaccorso wrote:
> Hi
>=20
> In Debian bug https://bugs.debian.org/1153524 reported a regression
> after updating from 6.1.y to the 6.12.y series, explained as follows:
>=20
> > After upgrading an NFS server from the bookworm 6.1 kernel to the
> > trixie 6.12 kernel, blocking locks taken on an NFSv4.2 export by two
> > different clients are no longer woken up when the holder releases
> > them. The waiting client stalls for about 30 seconds (the client-side
> > NFS4_LOCK_MAXTIMEOUT back-off) instead of getting the lock as soon as
> > it is released. Setup
> >=20
> >   *   Server: Debian 13.7, linux-image-6.12.116+deb13-amd64 6.12.116-
> >       1, nfs-kernel-server 1:2.8.3-1. The export is on ext4 (md RAID),
> >       options sync,wdelay,hide,no_subtree_check,sec=3Dsys,rw,secure,roo=
-
> >       t_squash,no_all_squash.
> >   *   Clients: two Debian 13 hosts running 6.12.116+deb13-amd64,
> >       mounted with vers=3D4.2.
> >   *   The clients have run 6.12 since August 2026, and cross-client
> >       locking worked while the server ran 6.1.0-54-amd64. The stalls
> >       started on 2026-11-05, when the server moved to 6.12.115-1.
> >       Nothing changed on the clients that day, so the regression is on
> >       the server side.
> >=20
> > Reproducer
> >=20
> > client A:  flock -x /mnt/share/testfile sleep 5
> > client B (1.5 s later):  time flock -x -w 60 /mnt/share/testfile true
> >=20
> > Expected: B gets the lock after about 3.5 s. Observed on 2026-11-09
> > with 6.12.116-1: 31.61 s. With both processes on client A, the wait is
> > 3.51 s. Server-side traces (6.12.115-1, 2026-11-06, kernel tracepoints
> > during the same test)
> >=20
> >   *   The blocking LOCK from client B (WRITEW_LT) reaches nfsd, but
> >       nfsd sets the lock without FL_SLEEP: posix_lock_inode shows
> >       fl_flags=3DFL_POSIX only. The server therefore treats it as non-
> >       blocking: it returns NFS4ERR_DENIED and records no blocked lock.
> >   *   When client A releases the lock (OP_LOCKU), no nfsd_cb_queue or
> >       nfsd_cb_notify_lock event appears. CB_NOTIFY_LOCK is never sent.
> >   *   The client behaves as designed. It waits for the notification up
> >       to the 30 s cap, then retries: two LOCK attempts in total, at t0
> >       and at t0+31 s.
> >   *   I found a recent nfsd series that fixes the FL_SLEEP test in
> >       nfsd4_lock (introduced by 7e64c5bc497c), but for the opposite
> >       case: FL_SLEEP wrongly set on non-blocking locks. This report
> >       may be the mirror case, but I have not confirmed the root cause.
> >=20
> > Impact
> > Any application that serialises on files shared across NFS clients
> > stalls for 30 s per contended lock. In our case, PHP file sessions on
> > a two-node web front caused gateway timeouts. We have worked around it
> > (sessions moved to a database, load-balancer session affinity), but
> > the bug still affects other shared directories.
>=20
> It was forwarded to th NFS list:
>=20
> https://lore.kernel.org/linux-nfs/SADPR02MB574770B2C27CA5277D9878958CE84D=
2@SADPR02MB574770.namprd02.prod.outlook.com/T/#mf090eb57d7770d471224ec0cb6a=
564ae2010d75f
>=20
> Jeff Layton determined:
>=20
> > Ben Coddington's series fixed the check in v6.13. None of it went to
> > 6.12.y:
> >=20
> >   8cf9a01edc21 ("fs: Introduce FOP_ASYNC_LOCK")
> >   2253ab99f2e9 ("gfs2/ocfs2: set FOP_ASYNC_LOCK")
> >   7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable
> > filesystems")
> >=20
> > The recent patch you noticed is 246a90a5109b ("nfsd: fix FL_SLEEP
> > being set unconditionally for all LOCK types"). It fixes a bug that
> > 7e64c5bc497c introduced, so it needs to be backported along with the
> > other three.
>=20
> The 4 patches following are matching the above.
>=20
> *Though* I defintively prefer if those will come directly from Jeff or
> will get an ack from him here.
>=20
> In Debian we will be in need to apply those ideally with the next round
> of updates we are going to push.
>=20
> Regards,
> Salvatore

This all looks fine to me. Thanks for doing this, Salvatore.

Reviewed-by: Jeff Layton <jlayton@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133963;
	b=10TW0p177vXKYMpjdiS/kwUhaaUMD56JD+E0aG3+dDt3NVAvmrWcQwoRcasQyk/XziHH
	 QDVR+bRLEsqiOv4QMpht6BsCm8Q1guaupjSYaFXxw6xBO3axIMduTAHLkzMoWNmi3+nHL
	 xyUZni/IgBnbbS14OA7jvmonGhkaDAN7hO5JFQHlmojFXX5PZbWRa+hzyupV9T/Ivn83v
	 5VfMldnJmjix/3Y4AD8faySlv9awsLVhvnBMnZCpCUp+c8wfLvQvUW5D+g/CV5XvloCHp
	 BAZK0FF4m0KPXuuggY3v/WVzso1BWKvi1PCUFY3e5rjDXmHkb168oHHmkLepZ+6x89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133963;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ycispj2259lTzBWar5njY2vUpAd3jS0dDejwaWTmY68=;
	b=1AQjn9FOozeG7IxRzNZrHJZlGbUgq+ca3q4R7olt6WuJAWP0lH7kZC6gSG+pDH/thJOw
	 1s+dOjGJDJWWSfrsn/LJhLvEdOICb/qXn/BJe2d+v6xrqAnkXoB6dmelwhSkv3BtFIXd4
	 NAxzs+G4k3+yZHu4H493gP9p6Lq+Y594ysfdfuFs1IG7KJCdpnW23eFIbnfD37wJ9Mfp1
	 BJUYgKZVq8qGiEIKNSNrEB7QoFmX0jTYIa9jLh/c3vEC5vriiD/5pLTQDRnITU8hzCdLV
	 jwP9FDOPqXzmEUFcOC6r/duNNbX+JHgChWk2AS5Nimg6doj94c/BHBWc3SnBwaheCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWj+L8Bz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08281606A31A;
	Tue,  1 Dec 2026 14:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWj+L8Bz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135BE1F0089C;
	Tue,  1 Dec 2026 14:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133962;
	bh=ycispj2259lTzBWar5njY2vUpAd3jS0dDejwaWTmY68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CWj+L8BzloFoUHxGBsc5B9ZZa728dt2hoJ6KHXMdk5CIVHZ0uEXlMyxRy7vo4Pzbo
	 UhlOpdPvZClJWJhcxd4mZLKOfPCFHpH9Vaq/e1POLGFWqkoZopPlIOOJcmG4VQ+ojz
	 lwwuwd15+nhYea3Ft1JCzvgTHsdIdv9r/mMC/gGyr4qh02JWKNuIMQlQA1/AVraQQe
	 OWmWokcovPnjzb92Hd7P4er8K7qO9++7sEpmhs44STF9ijXSegboIlN0Lgk3GzWYZ2
	 yPgiJyVf1UwqEbgfTEV1IpRM6obk2aYot/7hwMw15cxQfK2kjmUHBUey2zy7onFrDZ
	 3c4+ZIyziIJOA==
Message-ID: <28b95155ac40f5435eb94f206ff1e35111ce481a.camel@kernel.org>
Subject: Re: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by
 CB_NOTIFY_LOCK since 6.12, cross-client waiters stall 30 s
From: Jeff Layton <jlayton@kernel.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>, "linux-nfs@vger.kernel.org"
	 <linux-nfs@vger.kernel.org>
Cc: Chuck Lever <chuck.lever@oracle.com>, "regressions@lists.linux.dev"
	 <regressions@lists.linux.dev>, "1153524@bugs.debian.org"
	 <1153524@bugs.debian.org>
Date: Tue, 01 Dec 2026 09:06:00 -0500
In-Reply-To: <SADPR02MB57477008DD7FC05578586D9C93E84D2@SADPR02MB574770.namprd02.prod.outlook.com>
References: 
	<SADPR02MB57477008DD7FC05578586D9C93E84D2@SADPR02MB574770.namprd02.prod.outlook.com>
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

On Tue, 2026-12-01 at 09:56 +0000, Julien Leclerc wrote:
> Hello,
>=20
> Since our NFS server moved from the 6.1 kernel to 6.12, blocking locks
> taken by two different NFSv4.2 clients are no longer woken up when the
> holder releases them. The waiting client only gets the lock after its
> 30 s back-off (NFS4_LOCK_MAXTIMEOUT). I reported this to Debian three
> weeks ago (https://bugs.debian.org/1153524, in Cc). It still reproduces
> with the latest 6.12 stable update, so I am bringing it here.
>=20
> Versions (server side, Debian kernels)
>=20
> Last known good:  6.1.0-54-amd64 (bookworm)
> First known bad:  6.12.115-1 (trixie)
> Still bad:        6.12.116-1, 6.12.118-1
> Mainline:         not tested
>=20
> The clients ran 6.12 for three months before the server upgrade, and
> cross-client locking worked during that time. Nothing changed on the
> clients when the stalls started, so the regression is on the server.
>=20
> Setup
>=20
> - Server: Debian 13, nfs-kernel-server 1:2.8.3-1, export on ext4 over
> md RAID1, options sync,wdelay,hide,no_subtree_check,sec=3Dsys,rw,
> secure,root_squash,no_all_squash.
> - Clients: two Debian 13 hosts, same kernel as the server, mounted with
> vers=3D4.2 (local_lock=3Dnone).
>=20
> Reproducer
>=20
> client A:               flock -x /mnt/share/testfile sleep 2
> client B, 1 s later:    time flock -x -w 60 /mnt/share/testfile true
>=20
> Results on 6.12.118 (server and clients), 2026-12-01:
>=20
> A holds, B waits:       30.55 s, then 30.65 s
> B holds, A waits:       31.93 s
> A holds, A waits:       0.54 s (same client, control)
>=20
> Server-side traces (6.12.115, same test, kernel tracepoints)
>=20
> - The blocking LOCK from client B (WRITEW_LT) reaches nfsd, but the
> lock is set without FL_SLEEP: posix_lock_inode shows
> fl_flags=3DFL_POSIX only. nfsd treats it as non-blocking, returns
> NFS4ERR_DENIED and records no blocked lock.
> - When client A releases the lock (OP_LOCKU), there is no
> nfsd_cb_queue or nfsd_cb_notify_lock event: CB_NOTIFY_LOCK is never
> sent.
> - The client behaves as designed: it waits for the callback up to the
> 30 s cap, then retries. Two LOCK attempts in total, at t0 and t0+31 s.
>=20
> I noticed a recent nfsd series that fixes the FL_SLEEP test in
> nfsd4_lock (introduced by 7e64c5bc497c), but for the opposite case,
> FL_SLEEP wrongly set on non-blocking locks. This may be the mirror
> case; I have not confirmed the root cause.
>=20
> Impact: any application that serialises on files shared between NFS
> clients stalls for 30 s per contended lock. For us it was PHP file
> sessions on a two-node web front, which caused gateway timeouts. We
> have a workaround in place, but other shared directories are still
> exposed.
>=20
> The affected server is in production, so I cannot easily boot a
> mainline kernel on it. I can test patches on the Debian 6.12 kernel,
> collect more traces, or try to reproduce on a separate test setup if
> that would help.
>=20
> #regzbot introduced: v6.1..v6.12
>=20
> Best regards,
>=20
> Julien Leclerc
>=20
> Directeur technique
> Saatchi&Saatchi
>=20
> 145 rue de Courcelles
> 75017 Paris
> (+33) 6 62 83 71 93
>=20
> julien.leclerc@saatchi.fr
>=20
> www.saatchi.fr
>=20
>=20

Thanks for the detailed report. The traces pointed straight at the
problem.

In v6.12.y, nfsd4_lock() sets FL_SLEEP on a blocking LOCK from an
NFSv4.1+ client, then clears it again unless the exported filesystem
sets EXPORT_OP_ASYNC_LOCK:

        if (!exportfs_lock_op_is_async(sb->s_export_op))
                flags &=3D ~FL_SLEEP;

Only gfs2 and ocfs2 set EXPORT_OP_ASYNC_LOCK. On ext4, every blocking
LOCK reaches vfs_lock_file() as a plain FL_POSIX request. NFSD does
not queue an nfsd4_blocked_lock for it, and posix_lock_inode() does
not add a waiter to the conflicting lock. The LOCKU from the other
client then has no waiter to wake, so NFSD never sends CB_NOTIFY_LOCK.

v6.1 tested f_op->lock instead. ext4 has no ->lock method, so FL_SLEEP
stayed set. The check changed in v6.7 with:

  2dd10de8e6bc ("lockd: introduce safe async lock op")

Ben Coddington's series fixed the check in v6.13. None of it went to
6.12.y:

  8cf9a01edc21 ("fs: Introduce FOP_ASYNC_LOCK")
  2253ab99f2e9 ("gfs2/ocfs2: set FOP_ASYNC_LOCK")
  7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable
filesystems")

The recent patch you noticed is 246a90a5109b ("nfsd: fix FL_SLEEP
being set unconditionally for all LOCK types"). It fixes a bug that
7e64c5bc497c introduced, so it needs to be backported along with the
other three.

All four commits apply to v6.12.118 with one trivial conflict in
include/linux/fs.h. v6.12 already defines FOP_UNSIGNED_OFFSET as bit
5, so FOP_ASYNC_LOCK goes in as (1 << 6), its value in v6.13. I've
only compile-tested the result. Could you try it on your test setup?

A Tested-by from you would help the case for taking the series into
6.12.y.

#regzbot introduced: 2dd10de8e6bc
--=20
Jeff Layton <jlayton@kernel.org>

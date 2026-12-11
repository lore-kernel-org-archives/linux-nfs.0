Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989808;
	b=kPMycASJGQsGR8fqI0cR4kPzndYsE20CgIitk++PIjCCq0ahbT31Tr5XPh9Ohq4LmIlq
	 EFxUiM557Q2Ei2k8BrFfpJHQdMuBTADQ792UmArlDaCPQMqMro+9/cRjuBCI0PI7H5r/v
	 A8G1qTczrlKQwElB3sWVVVNau0Nh+oYtH4E9Vz7KB31JxjGK9GUZRVWSipMOJvSusEVmJ
	 kCd9G87LJK4kcSx09jsT7M7vcgSBdWdqgGwC19fQtTmGzMUA0b+JxPQPRs/+BZlXVbC4k
	 U+SKutmbxfc+kp7IWWmJUEgJTa3bLo1Kv0IrwZbi09pb3bKED0FCD55aD4gUQkObhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989808;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=GnifTwneHzlPa2K0xiFDchJHc+NLZ16QiAXpzy2EWaE=;
	b=KGn/oZpLiidXjkIh16v11W+7ej3qRXatEgJfSJJHK4GpEkWrsTTVA5eqzbq/h2OJPPbz
	 xnUsMF4GkRoZ9AomuCbuPKjUEFtN8faIuQE7fxH6o2ocdWtQ9sTUDc8/DlNrUisZhAE4c
	 sa7bEXQfPSFiueFB1KjAcYN3hyAydWoWhEBkR7aj85oqK2AmuFrRXcQFzxbt5nrC1nVJI
	 kCpZC8MaUUU6CGk0OX9c194VvrIN6rlHMNgMFt7yM4Zi21p1IDa0c8btMvYGB3Q3UzkXV
	 0eAzn5a6F1RJmZWbPNn+Dd+Od8H3pkhpvkPZhxu02ojfhnDgSlGUPf/rDOe/oJVvpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdqQEunC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A45606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 11:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdqQEunC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077941F0093B;
	Fri, 11 Dec 2026 11:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989808;
	bh=GnifTwneHzlPa2K0xiFDchJHc+NLZ16QiAXpzy2EWaE=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=VdqQEunC1Crn0qfpKls0QLngQb1EkD0xPd92eI2B9WZMBu1vdtgz211ZcC8qsdduw
	 NI9UbTMln4nNJHP8mPh1/fBkJn+xHO3J3ISnh9sJRCbVuOOWZo+TxcqjqnWBqDxhnZ
	 dXj1W5KDReh2jX7pWraSBW9or8I/ITI/9iASxRmsvRgm6x5/0SsnhrlrRIWVVu+47v
	 w9nYBp7JFOKw0P+uXGjaSLJBUKFDZ9J1vOc+EnnonZWdosgXu3+yglBVajlEDmzYfv
	 xTdOY/mkFek3E8CIAb7VTPxreEce++t2ghqO5fOLxT3ixreT9FLj6dWgx1fBHg6YSm
	 VZcA03GYwXw7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D416D380045F;
	Fri, 11 Dec 2026 11:50:07 +0000 (UTC)
From: ericyunlinchiang via Bugspray Bot <bugbot@kernel.org>
Date: Fri, 11 Dec 2026 11:50:08 +0000
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: anna@kernel.org, trondmy@kernel.org, cel@kernel.org, 
 linux-nfs@vger.kernel.org, jlayton@kernel.org
Message-ID: <20261211-b221261c5-8c3c5d4a68fc@bugzilla.kernel.org>
In-Reply-To: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

ericyunlinchiang writes via Kernel.org Bugzilla:

A possible cause, which I could only reproduce with a reconfigured or modified server in QEMU: when the server
answers GET_DIR_DELEGATION with NFS4ERR_INVAL, a 7.0 client returns EINVAL from statx() on that directory once,
on the first statx after readdir, and later calls work. I got that answer from the server in two cases:
  (a) a 6.19.11 or 7.0 server with fs.leases-enable=0;
  (b) a 7.0 server exporting a filesystem whose directories have no ->setlease (simulated with a modified tmpfs).
Stock servers with default settings did not fail here. A 6.8 server answers NFS4ERR_NOTSUPP instead, which the
client absorbs by not asking that server again (from reading the code), so it did not surface there.

Could you tell us: the server kernel version and exported filesystem (ZFS version if ZFS), fs.leases-enable on the
server, the client kernel version, and whether nfsv4.directory_delegations is set? An nfsd_compound_status trace
or a packet capture from the server would show whether GET_DIR_DELEGATION fails with NFS4ERR_INVAL.

What made the error go away in my setup (one run each):
  - client: nfsv4.directory_delegations=0, tested on a 7.0 client (kernel command line) against (b);
  - client: 515af10044f1 ("NFSv4: retry GETATTR if GET_DIR_DELEGATION failed", v7.1-rc1), tested as 7.0 plus that
    commit against a 7.0 server with fs.leases-enable=0 and against (b), and as 7.4-rc6 against (b);
  - server: b0bf14546bce ("nfsd: fix GET_DIR_DELEGATION when VFS leases are disabled", v7.1-rc4, also in 7.0.10;
    not found in the 6.19.y changelogs), tested on top of 7.0 with fs.leases-enable=0 and for (b), where it covered
    the missing ->setlease as well;
  - server: leases enabled, for (a).

A 6.18 client never sent the request and a 7.0 client did; going by the commit tags this is probably
156b09482933 ("NFS: Request a directory delegation on ACCESS, CREATE, and UNLINK", v6.19-rc1), which
515af10044f1 names in its Fixes: tag. Not bisected.

For (b): on 7.0, kernel_setlease() returns -EINVAL without ->setlease (2b10994be716, v7.0-rc1). On 6.19.x a
missing ->setlease falls back to generic_setlease() (both from reading the code); on 6.19.11 I only reproduced
it with fs.leases-enable=0. So for a 6.19.11 server with ZFS, (b) would not apply. OpenZFS has a commit titled
"Linux 7.0: also set setlease handler on directories" (openzfs/zfs#18331, 2026-03-17); I have not read
or tested it.

No 7.0.y or 6.19.y stable release up to .14 has 515af10044f1 (searched the kernel.org ChangeLogs by subject), and
kernel.org's releases page no longer lists either branch. A 6.19.x client was not tested. I have not checked
whether Ubuntu's 7.0-based kernel carries 515af10044f1; if not, that would be a Launchpad report.

I will attach RESULTS.md (a summary of the runs), run-index.md and run_index.py (every run, generated from
the console logs), statxloop.c, server-nolease.patch and the config fragment in a follow-up comment. Console
logs are available on request.

The QEMU tests were run by an AI coding assistant (Claude) under my direction.

View: https://bugzilla.kernel.org/show_bug.cgi?id=221261#c5
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)


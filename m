Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474832;
	b=x+QGZKZ565EFtG3o9U1HbvJF07CSgXk/ZXLKp2BfwC3Vod7x/JT+FKDiZYbOGaDVYhJg
	 11aZdk9O5Ld4BPRfcLqE46a2GzH6KwcBI2dClQtv4khnVYOTFG9HlFYfCz7v8yEiF4ioD
	 P9J4ibPadJ7MIc5/3f1sZ0b+LXYwOKKdN32cMaqhrRQQCuK4X2GWoV2K2cC8A/XhpL4zk
	 oSnqsIBujIdv+XttO013bbMybRIhXZ7vQXMK3ewnZP9e7hXPwl4uRbfv6NsXgi0FE0FeX
	 A3h0uvl+PA02nQeD9pemxPAExYsrCQugHY0VtRHmnwg8/h3vDZ/gBBc9jWDFOsV3/+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ki8akdn9HsUO/NcFvuL6roy8BiHp708pn1zZt90rHAc=;
	b=n9CYdhIQbpISgVsH6W75nuqSXztjuOJ2gXq5i2xWmjpkVynLWTFzpJdNyZ6urLgmcSko
	 TXh7W8n01TprHf2ogq7KADj5oHT0HNR8aS4HXLzdNM3INq3dF6tD1A0biUDD9N8F+S8AY
	 PTDT6BQEF8/d36JTpps6lmH9h9/kyvuzcvPxkLbq9taHSr8mlNg0/v1DDH5xekk6QyPmz
	 O/FKwQd3zEgPgDHUw1NOJ9Vu7t5Ug5fCReB2TXIE5Dlc5a+znVjUVjK3qURIyim44yzzs
	 IHJcn0lzaP2tjS1sIDpLbMcjpq0b7r5vMhHrosmKHfRwALAu4uMZ412ZRPko/d0WNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noAt7oDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F76E606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 02:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noAt7oDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D627C1F00936;
	Thu, 17 Dec 2026 02:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474832;
	bh=ki8akdn9HsUO/NcFvuL6roy8BiHp708pn1zZt90rHAc=;
	h=From:To:Cc:Subject:Date;
	b=noAt7oDAv9DpBSBCw3AFcLZOaOYZMPMPvRMZbAfshHGv6t3cCi0nDZLAmbUZwUxx5
	 bjt9JHXlZvIGq9SvOFc7pIDjHkJJ7nECqgAogr8Mry49Vxvu6plwt9Tp5j3EfBklJ1
	 nlkbCGBKdffNMtHSzvRaCe3QG5TsJC29M5ipgiM+x/0yoA2Q5BzS9gJ3jqrXm5nSC3
	 ZUzMiXRqNyI61ifD0q4sdB12UAMFtUNKu4StvmQ7hUrLYeA6BUUxQNcwPEqgQg5u7H
	 jq+5om1L1Y8eGV6kVXbdyXEb6xVTfzTjVURL723sTmNGGvT/H6HO7OOuaS2U2xYFSI
	 Aqa5qu4YbPOMg==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 0/2] NFS/localio, pNFS/flexfiles: retry LOCALIO I/O that fails with DELAY
Date: Wed, 16 Dec 2026 21:33:48 -0500
Message-ID: <20261217023350.74607-1-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Trond,

You reported that the flexfiles error handlers call rpc_delay() on an
rpc_task that LOCALIO never runs.  LOCALIO maps a local -EAGAIN,
-ETIMEDOUT, -ERESTARTSYS or -ENOMEM to NFS4ERR_DELAY.  The handlers
answer that status with rpc_delay(), and rpc_sleep_check_activated()
then warns.

Your linux-next has two fixes for this report:

  d658adb82c706 ("NFS/localio: don't run the release of a failed COMMIT in the submitter")
  79025f8ef6bc ("pNFS/flexfiles: don't delay or restart an rpc_task that LOCALIO never ran")

d658adb82c706 sets the COMMIT's tk_ops before the error handler uses
them, when LOCALIO cannot allocate its fsync context.  79025f8ef6bc
stops the warning, but it also removes the wait.  Two problems remain,
and this series fixes them:

1/2: LOCALIO restarts the failed I/O at once, inline in the completion
of the failed I/O.  While the local error continues, the retries do not
pause, and each retry nests on the stack of the one before it.  This
patch waits NFS_JUKEBOX_RETRY_TIME and retries from delayed work.

2/2: ff_layout_write_done_cb() does not restart a WRITE that the NFSv4
error handler retries.  LOCALIO sets the write verifier before the local
write.  So a FILE_SYNC WRITE to an NFSv4 data server can fail with
NFS4ERR_DELAY and still end as if it succeeded.  Its data is then lost
without an error.  This patch restarts the WRITE, as the read and commit
callbacks do.

Testing: knfsd's flexfiles layout and a loopback NFSv4.2 mount, so
LOCALIO does all data server I/O.  A test-only patch, not posted,
returns an error in place of the local read_iter(), write_iter() or
fsync.  Switches in it select each case on one v7.3-based kernel.  The
functions that this series changes are the same there as in linux-next.
I read the data back from the backing file on the server:

                          d658adb82c706 and
                          79025f8ef6bc          With this series

  COMMIT error once       no warning, data OK   the same

  WRITE error 5 times     5 retries at once,    retries 5 s apart,
                          nested 5 deep         not nested, data OK

  READ error 5 times      as for WRITE          as for WRITE

  FILE_SYNC WRITE error   dd succeeds, but      retried after 5 s,
  once, NFSv4.2 DS        the file is empty     data OK

In the COMMIT, WRITE and READ cases, the layout's data server is
NFSv3, and the test patch makes LOCALIO fail with -ETIMEDOUT.  In the
WRITE and READ cases, one 64 KiB I/O fails 5 times in a row.  In the
FILE_SYNC case, the data server is NFSv4.2, and the error is -ENOMEM.
Without 79025f8ef6bc, the COMMIT case gives the warning from
rpc_sleep_check_activated() that you reported.

These results confirm that this series, with d658adb82c706 and
79025f8ef6bc, resolves the problem that you reported.

Thanks,
Mike

Mike Snitzer (2):
  NFS/localio: wait before a retry of an I/O that failed with DELAY
  pNFS/flexfiles: restart a write that the NFSv4 error handler retries

 fs/nfs/flexfilelayout/flexfilelayout.c |  1 +
 fs/nfs/localio.c                       | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)


base-commit: 089be476fb959ce5a348be492fbb8b707e976f7e
-- 
2.52.0


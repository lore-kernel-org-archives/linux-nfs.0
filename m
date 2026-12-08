Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734706;
	b=yKTXOea29RI6rZncnfglTswXimsEW7pGJWAXgrHknUdgunW4tEHwBIp75cKlIzCWf68j
	 WqIoA9NfQ4PeYTe9H3ui7+OEZ+2oq/9P62cFZzCAgGsIz7muywXf7qnjKN92ARzTEdZR2
	 oh904OWqq98ZDYsma1PJm2N1d3cy+9QfzmfkXZGip4quq6T0+EQPGNIpeCNBoeG2E31qL
	 efNp3f+aXwKraulyPUKD1Bk9nsDSNYTaaI5CkZH+rHZEFIYuviQ0LHC9a8C7ZBnoMzLui
	 /6qhA+ykJBgPP1aK3okbr2G8nJpGOOi22CyT/f3EpHicbPiNmx4v++ymseJYrH/9ojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=twQcx8FD34tkJbe0DS/JOuRGSUrECBgQbHdOPsqrF/o=;
	b=Mo+nh7lpvViHS6oLhanUCvXwyQLO1L2EAXTA9c3Ic3+pNPSGOCPBHHUoK2RkC8pGCCJs
	 sS4pfqfW4aY7pnOZ3JzZL1cRErO4VymJEd+Ny21xLk8VmaUyGGs5JjU/8iFl6ulGL9EUN
	 HFtQlgLR9GDd4SIUMg2ddK2is5pnn4SS6YlQZoCMyZlFT2dJHf46LbGmRfQ43Ww8axjZ7
	 Xx6jvKfFjZyqCrtd5Ocrxdve0OnlMqNEM+o2bdX4Ax+OfElkpfuiGOjTleUFdcios/eyM
	 u6+S7Win3h7UC9MvfF62l8KNYCh06iyVBt7nbrhLlBX/FiQuKcMY34JdmRmgMpK93QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Dn8V3UY1;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B872606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B872606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Dn8V3UY1
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862df509ccbso2718774a34.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734705; x=1797339505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=twQcx8FD34tkJbe0DS/JOuRGSUrECBgQbHdOPsqrF/o=;
        b=Dn8V3UY11mRPmN8Blvyn4gD+r27lK/a2+8565V/oqf9twrWLvmsBdghzlAoRe6qFws
         BeMeEQQo+SVxkAmhWAHjEK97ifMB081wkM8n+GZ5pcSLiBaeHfke4+SIr2T2OKkk7UAk
         GrCDDW/WQ4fNn8ZKOJypvv1eVNcATwlO/dVqpqhKt3l+4hQKJhy3qlyQ5OYjJgtc8r7t
         en+XwMs3gEq3Kojib/yVRFEeXdRNXQo+E5qTaSTQPN2f5TSmxM5VYeRbzOR9bc+Xd6R7
         Z6xgMf222eNTQlOukbqJseKCjYqarNspgRT2wht+ITGDul4kbH1UvXaZZdfAzqEzyvXc
         JUDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734705; x=1797339505;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=twQcx8FD34tkJbe0DS/JOuRGSUrECBgQbHdOPsqrF/o=;
        b=I7CSuMplXPWDq+0Zk3diSnhmzNSDmtbNddBA73zPLAgFB+2WXRWLf2K2chckd6+kOM
         B2fQWAUvoh9zQBskinC66hbEcrFMkqA710nn8SJDj5OuJuQi9KBRgVVPNq2vdK2sDE2j
         54n8K398O4NAkh6iPT8Tx/7aVet8MOHH1iBLWsrzcCwj8EFbPDZ0NS4slgkIhhptp6SJ
         Ll+rIqhV4E9fJI4SpB8ArOwHtUcDtludiAa7Rrl/ftLyGj+uy8rquHXC0DrG4M23cUfw
         YbdwTnhJU6pvS4Ky6MUUzWy62TbypOrl6Y7wV4WBpzip1McIdreucDSB3Are6Y4TPum7
         TGtQ==
X-Forwarded-Encrypted: i=1; AL+hErFaREN8MYD/cpH/OmI3jXulef04TjrXWMhdwgBLddD0woj4SpuKhtrcj2883dmVA+m+y17ag+m61VQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i45xFB829RRELrzBfAB6uXSNTSpfOFqfYx0sGVEL636D+7/76
	ieDkoeT1fUpfa5NIdt7tbGIMnJ9iEE3hIJMVZ4gnD1pKNdNkN1rZdWvU0yXsQJalIoA=
X-Gm-Gg: AZFdTZdVE2UWtfoc8cvcWXnqP/54vtP09Wb5fkLKRmxCYdN2INYTdNTNT/S5xVM1dJg
	1fnghGxTzN9ogGVfhxEhHFC5W7WucxUc7hUi8q4asS6tWMERHCNNGb+ovi/ig5LInrra2d8Mrc8
	aSLWJ+dW3brno0RvToso6jSxdyWNMQYrCicMprxu++yS5wyrz6Vw/7tauD8/S5kOW4xxy04WIIF
	NcFmuyg9Ale920SNKaxQZfD+utN5QZJCnoSHYrDr6tEIpjXJCp1epouzvra+bsXUtDZKzb3BR/X
	f7LpU/8hk+3CTbX7p2oDJoqT3R9jVPomb3kvmDsdowtRkOw4U6Jjo9Q6p/yJMMHnaLwZIilr0mv
	FDGeR/g1XCBR7STh7iwX6Q5BTUsI8hH4tUfik4DaS6leuUokkj6vBGc+RwgBaoHKtmZlvUlzmHD
	VSIwjycUQkUHkHaXBYSI/3H7GlGJNdadS8/WcGVhTxb7+tQq8y7dil6a2zgH8qG5LMEYF+e3vtp
	oIzlA+D0cIZiKJdgFPJv8OOf9kj5D/xh1AlpDomqFvRj2+RqCAJsQ3hfbjUxdK2qD8XCLPm4a5u
	PhRipECsR3JUyyKDGIw/LkZ1yTKqu1ZJTg2TQ/NJJHrFb7v46lCJpmDa3hnw5rSH8UzAlHdd
X-Received: by 2002:a05:6830:2303:b0:862:e9e6:62b0 with SMTP id 46e09a7af769-863f89cfc74mr13089218a34.9.1796734704678;
        Tue, 08 Dec 2026 04:58:24 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:24 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 00/14] pNFS: layout recalls and writes that have to be resent
Date: Tue,  8 Dec 2026 07:58:08 -0500
Message-ID: <cover.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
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

From: Benjamin Coddington <bcodding@hammerspace.com>

v3 answered a CB_LAYOUTRECALL with NFS4ERR_DELAY while I/O on the layout
drains.  Trond pointed out on 5/6 that a layout segment reference does
not mean I/O is in flight: a pageio descriptor keeps its segment while
it waits for a folio lock or faults in an O_DIRECT buffer, and a commit
bucket keeps one until the COMMIT is sent.  Those holders keep a recall
from completing, and what they wait for can be waiting for the layout
the recall holds back.  Two cases deadlock, with or without v3:

 - An O_DIRECT write whose buffer is an mmap of the same file.  The
   writer faults the buffer in with its descriptor and its commit
   buckets holding segments, and the fault's read waits for a layout.

 - Writeback that has queued one folio and waits for the lock on the
   next, while the task holding that lock is in nfs_wb_folio() or
   nfs_read_folio() waiting for a layout.

This version stops those holders from keeping the layout in use.
Patch 10 adds a second count on the layout segment, pls_hold, which
keeps the segment allocated without keeping it on the layout.  Patches
11 and 12 move the pageio descriptor and the commit buckets to it.  They take a
reference only when they put I/O or a COMMIT on the wire, and if the
segment has been invalidated by then the requests are sent again with a
new one.  Patch 14 is v3's file recall patch without the flag that
blocked LAYOUTGET: it answers NFS4ERR_DELAY only while a segment in the
recalled range is in use.

A held segment keeps its mirrors on the flexfiles layout header's list
after the segment has been returned, so patch 9 has the lookup for a
deleted deviceid walk the segments that are on the layout.

That resend path is the one the mirrored write fallback series fixes,
and the recall tests don't pass without it, so its remaining three
patches are here as patches 3, 5 and 6, and that series ends:
https://lore.kernel.org/linux-nfs/cover.1795148523.git.bcodding@hammerspace.com/
With patches 10 to 12 and without patch 3, an O_DIRECT write under
recalls returns success with mirrors left holding old data.  Without
patch 6, KASAN reports a use-after-free of the mirror array.

Patch 4 returns the error from an O_DIRECT read whose requests were
all dropped, and ends the read's count at the first request dropped.
Patches 7 and 8 pace the O_DIRECT write resend, which otherwise runs
without a pause until a layout is available.  Patch 7 is 2/5 of the
FF_FLAGS_NO_IO_THRU_MDS series unchanged:
https://lore.kernel.org/linux-nfs/cover.1795122899.git.bcodding@hammerspace.com/

Splitting the references also solves the nfs_wb_folio() problem I
asked about on 1/5 of the FF_FLAGS_NO_IO_THRU_MDS series.  With patch 11
a task can wait for a layout with the folio locked, so patch 13 has
nfs_wb_folio() wait and resend a folio that the layout driver refuses
with -EAGAIN.  That replaces 1/5.  The rest of that series is posted on
top of v4 of this one, and I'll rebase it on this version.

v3's 6/6 (write through the MDS while a recalled layout drains) is
dropped.

Patches 1 and 2 are new, and each applies without the rest of the
series.  Since commit 8c13019a785d ("pNFS/flexfiles: don't report an
interrupted DS connect as a DS error"), a task with a fatal signal
loops in nfs_writepages() when the connect to a data server is
interrupted and the layout allows I/O through the MDS.  Patch 1 ends
that write with the signal's error.  Patch 2 keeps nfs_redirty_request()
from dropping the last reference to an open context in writeback.

Tested on a KASAN kernel against a reffs MDS that hands out six-way
mirrored flexfiles layouts with FF_FLAGS_NO_IO_THRU_MDS, with knfsd as
the NFSv3 data server so that writes are UNSTABLE and need a COMMIT:

 - Buffered and O_DIRECT readers and writers on three files while FSID,
   ALL and FILE recalls, with clora_changed set and clear, run in a
   loop.  The files and each of the six mirrors match the data written.
   On the base, a buffered write(2) in this test fails with EAGAIN in
   some runs.  With patch 13 it doesn't.

 - The O_DIRECT write from an mmap of the same file, with an FSID recall
   sent while the writer is between chunks.  On the base the writer
   stays in ff_layout_pg_retry_wait() until it is killed.  With the
   series the write completes and the recall gets
   NFS4ERR_NOMATCHING_LAYOUT.

 - Writeback stopped after queueing its first folio, with a test-only
   delay, while a FILE recall is outstanding and a second task reads or
   writes the next dirty folio.  On the base both tasks hang.  With the
   series both finish and the data is correct.

 - Buffered data written UNSTABLE and not yet committed when an FSID or
   FILE recall arrives.  The data is written again with the new layout
   and reads back correctly.

 - A writer killed while its fsync waits for the connect to a data
   server whose port drops packets.  The writer leaves fsync.

Not tested: layouts with a single mirror, the files layout driver, and
the block layout drivers.  The changes since v5 to patches 2, 5 and 12
are for cases these tests don't reach, and were made from the review
alone.

The series is based on Trond's testing branch at 3e1999173432, which has
1/6 to 4/6 of v3 and 2/4 of the mirrored write fallback series.

Changes since v5, from the sashiko review:
https://lore.kernel.org/linux-nfs/cover.1796405840.git.bcodding@hammerspace.com/
 - New patch 1: a write ends when a signal interrupts the connect to a
   data server.
 - New patch 2: nfs_redirty_request() drops its request's open context
   through nfsiod.
 - Patch 5 (was 3): an O_DIRECT write that fails with a hard error ends
   its count at the bytes counted as requested.  v5 ended it at the
   start of the refused request, and a first part of that request may
   have been split off and sent.
 - Patch 12 (was 10): pnfs_generic_commit_pagelist() drops the open
   context of a commit that it doesn't send through nfsiod.

Changes since v4, from the sashiko review:
https://lore.kernel.org/linux-nfs/cover.1796306148.git.bcodding@hammerspace.com/
 - New patch 9: the flexfiles lookup for a deleted deviceid walks the
   layout's segments.
 - Patch 11 (was 8): a LAYOUTERROR takes its segment reference only if
   the segment still has one.  A descriptor's segment may have left the
   layout by then, and v4 took the reference from zero.
 - Patch 11: a write that is rescheduled from the submitter drops its
   open context reference through nfsiod, as writeback must.
 - Patch 11: the reference for I/O is taken without the inode's i_lock.
 - Patch 12 (was 9): pnfs_generic_commit_pagelist() keeps the layout
   header while it goes through the commit lists.  In v4 a commit
   bucket's hold could be the last reference on the header that the
   lists are part of.
 - Patch 13 (was 10): nfs_launder_folio() doesn't resend from an
   exiting task or a kernel thread, where no signal ends the wait, and
   a fatal signal is checked after every wait.
 - Patch 6: a failure to create the DS RPC client returns the layout
   unless the write goes to the MDS.  v4 retried at once on the same
   layout.
 - Patch 4: the read's count ends at the first request dropped.  A pNFS
   read that is resent can drop requests from the middle.
 - Patch 5: an O_DIRECT write that fails with a hard error ends its
   count at the request that was refused, whose copy another mirror may
   have sent.
 - Patches 5 and 6: the stable tag is v6.6+, where patch 3 applies.
 - Changelogs of patches 12 and 13 corrected (LOCALIO commit,
   nfs_update_folio()).

Changes since v3:
https://lore.kernel.org/linux-nfs/cover.1793627813.git.bcodding@hammerspace.com/
 - 1/6 to 4/6 are in Trond's testing branch and are not reposted.
 - New patches 10 to 12: the pageio descriptor and the commit buckets
   don't keep a layout in use.
 - Patch 14 (was 5/6): doesn't set NFS_LAYOUT_BULK_RECALL, so LAYOUTGET
   is not blocked after the recall completes and a partial recall only
   waits for segments in its range.  I/O is cancelled on every recall
   with clora_changed set.
 - 6/6 dropped.
 - New patches 4, 8 and 13.  Patch 7 is from the FF_FLAGS_NO_IO_THRU_MDS
   series.

Changes to patches 3, 5 and 6 since v2 of the mirrored write fallback
series:
 - Patch 5: when the current mirror asks for a retry, the other mirrors
   are not sent until it has been coalesced again.  The changelog no
   longer says the mirrors stay in step when their wsize differs.
 - Patch 6: a fatal error preparing the DS no longer returns the layout
   under FF_FLAGS_NO_IO_THRU_MDS.
 - Patch 3: unchanged.

Benjamin Coddington (14):
  pNFS/flexfiles: end a write when a signal interrupts the DS connect
  NFS: don't release the open context from nfs_redirty_request()
  NFS: resend O_DIRECT write requests that error cleanup gets with
    -EAGAIN
  NFS: report the error when an O_DIRECT read's requests are never sent
  NFS: send every mirror when one of them can take no more
  pNFS/flexfiles: don't switch a busy mirrored write descriptor to the
    MDS
  NFS: make the O_DIRECT write work a delayed_work
  NFS: wait before resending an O_DIRECT write that was refused again
  pNFS/flexfiles: look for a deviceid in the layout's segments
  pNFS: add a layout segment hold that doesn't keep the layout in use
  pNFS: don't keep a layout in use from an idle pageio descriptor
  pNFS: don't keep a layout in use from a commit bucket
  NFS: wait and resend a folio refused with -EAGAIN in nfs_wb_folio()
  pNFS: answer a file recall with NFS4ERR_DELAY while I/O drains

 fs/nfs/callback_proc.c                 |   8 +
 fs/nfs/direct.c                        |  77 +++++---
 fs/nfs/file.c                          |   6 +-
 fs/nfs/filelayout/filelayout.c         |   2 +-
 fs/nfs/flexfilelayout/flexfilelayout.c | 125 ++++++++-----
 fs/nfs/inode.c                         |   1 +
 fs/nfs/internal.h                      |   3 +-
 fs/nfs/nfs42proc.c                     |   6 +-
 fs/nfs/pagelist.c                      |  46 ++++-
 fs/nfs/pnfs.c                          | 233 +++++++++++++++++++++----
 fs/nfs/pnfs.h                          |  12 ++
 fs/nfs/pnfs_nfs.c                      |  79 ++++++---
 fs/nfs/read.c                          |   3 +-
 fs/nfs/write.c                         |  53 ++++--
 include/linux/nfs_fs.h                 |   1 +
 include/linux/nfs_xdr.h                |   3 +-
 16 files changed, 519 insertions(+), 139 deletions(-)


base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
-- 
2.53.0


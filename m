Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745897;
	b=0ZsMG2QZQKv08akt5jmSK3ehXkZPm5FcZXOtHYzw1p67cAomNCpMqnZePLrihkE29lUk
	 U7zGn6mUxv7hWHF7+UcHl/mbpXFqqeelDJCvrQxNLXDjBOTAybx+O5HdmKAsN21O1t0b+
	 QBzJoJLQEpgBJZeHxp8iAVGPkA46MqH86Bxx1jTfmcvy8LPPIu7QZYnQsoBD8UoEUwXH8
	 k436mRjwZmNCEG8ze6qsVk+GR+pPoHT2pgU3Ofw/PzgN4TOC7u6dwyBoBJROvXsyE/wlG
	 i6ABX65pWKkB5jadbnUeWqftylyzyRkNAk49d30WBWar9N+FegqIMgnTm6VTqgQR3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHgowsPDdMXeCn+l3c0hUKIhM7xg45NTc0ShJzVTdTg=;
	b=i8ADTNBjYD+2ACliTuMIgmEq5B62ljRpSh0fcwu4406JIZINCmOIOf4Kkl508TATjFGd
	 SlN/0JMWeIPIHNUuAMm493Ij/+nWZFTtck56X/zCm2IWF5iE3TKDIByUM98oH7neS6mDh
	 kiINr/S9iO0I3B4q1QAPU3sS4fRCXXf7Jv7nY3H2ke2gd1zj72g+byJqhfI1ojt3nwQmK
	 UzoL4jrMTU7HbLEbUsLmVjRIXMfmYOUggHWQMeGMr/6zt9esF78eTjmTcYPt7Zj2ynPjY
	 GOGbJ+2nO9NNdkM4Nd/JL64zh52zsGnK3z0KGTsenzbov1Z0btyiBAAQI/1Iccm2JMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OsJxKQgG;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4536C606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4536C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OsJxKQgG
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-85ac281604dso12687a34.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745896; x=1797350696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHgowsPDdMXeCn+l3c0hUKIhM7xg45NTc0ShJzVTdTg=;
        b=OsJxKQgGGygDS/VR0QRQExDPZwzueFde0VbV0dRJuDAu26dsboZWq8fZbCe9GKeP4k
         Jg2JPsIFsq3+vstmd+NTr/imR7kzxg165NbdUXGhVKMd9saqvT/ZGC0Kkk87Y5ZG6g3D
         5z2gN9Fn3hm92n2ZEZjkjdZbPlSpxFTwxNnyLBcwdyB1HDaW495YmA4E1eNMthIi6Qw7
         GbB+Zj8NQ9GK6AVK+Z+NvbXKCKY5F3ATZl0iFvkHMKWp+Eu+VUExpbjJSl+M/bKZfEh9
         nWA8ovo8OqJ3QmzmLisiVD7JFLHlX4G2qiC7bhenzX5Clwpx/E+EyfGVnZo23IrpmcRZ
         dNxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745896; x=1797350696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHgowsPDdMXeCn+l3c0hUKIhM7xg45NTc0ShJzVTdTg=;
        b=xpQAVPrRoVLMim4XuD+D5z1ZhWjmtX8QBV9HK+e7xvwYQoyWDKWHqm0i6J4TUKuZ63
         Cnt6R9KgEB7PtJnVFv1Pbs51DMYoR8UgXjF+xf6FX9EOVZghvlpGJsld+EmURUFcSiqh
         qqvSK73TnItbsWUM99EaIp2hWXOJ+J7BIL4KeNZyHTNfP8lSjYe6pwCfyQoJxFR+QL4M
         qHIm6rCFqh0fyXhgZgB6+7+zgKSu9ew1uz8FQuYHICQ2S6GFLasUV2tHNRSKmTKaJbEe
         m6zNqsJNIfudMnNG/Eq8xJRuHOklIQuHtLCFRn4c5cwYIB3Ha10itvtTcLpXOri/EYJK
         gxuw==
X-Forwarded-Encrypted: i=1; AL+hErHTT9LPycTC2SU+THFru3wUcPpLLIweyQeuXx0mYmSLd/6D1pK4Wyu3maVNgMmd+JhrdVhfOKVBCxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eFiJ6UKVH6+lX/BCsnJEvsw3LXfLW6u4TUNLuyW+La8NUVWZC
	BmkyQQ0mZQ0On5NLRDY50d0Y9jwNPYG57Dz/IYe0whXVIYSgw0K+51boIpIrBwk8iaw=
X-Gm-Gg: AZFdTZfCnsw5rGNNQQs0RcI1hAxISu59wMvR+VndoAO6vrblD7zq0cAXrDULY2NuOYO
	niDgYEVWiCpzjv6S/lA1IZCrmsHmppH+6KUNMNyFGpfu+zlEMgOIwV3rvHM1cF0dLLZ4DgkA9WS
	vsBoNsXzapKctbOoTj5amWZ086HDYONp3mEcCsZ7lYwwpC6Jbkjh8Z9rRmjClE7YoaY0bxeT4r/
	J9F5fb4f2jttYeKMwHrk41RFKPsiZPCSLZDBNSqeX3hbsR4LDIVa07lQH3e4nNGldfJRhQy/p9f
	X/yk1HiDixdwWznXOMVnTcchpDtOxfdjLBk20uX32KcqqewSZgobRsWd9P+JmWaIS19UNRWqg4C
	sVOvnKp8qJuGEhuKads2SY7ZFt3gb7Euq+6TJDi7JLp4S4zEdIQ5/XRkbEl99gSLUEvFD7sFokk
	1hrrqxZVO6IVPfwFno5yepqvgdSuwk11w1ATHzCluEWsb7b4AptWbCn2Gs1faVT+KTMqr70rBzk
	LyfTSHMVwYg/4QKNmg4jRPezVkBcF8chTxIWrmtHVnXqhx4BGCTNL6RdCwzc/IjrUy0iDIVwPtE
	0o/jThKgt1zCwLaZ1lXbefFj5cJlPeIHfvLzMmVA/h2POGoBFQ8l63sO0CScbiU+CCjfVNrl
X-Received: by 2002:a05:6830:6809:b0:861:5605:6b51 with SMTP id 46e09a7af769-863f89ec9f6mr13335294a34.27.1796745895796;
        Tue, 08 Dec 2026 08:04:55 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm14744034a34.23.2026.12.08.08.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:04:55 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 0/4] pNFS/flexfiles: I/O without a layout under FF_FLAGS_NO_IO_THRU_MDS
Date: Tue,  8 Dec 2026 11:04:50 -0500
Message-ID: <cover.1796743872.git.bcodding@hammerspace.com>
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

When a file's flexfiles layouts carry FF_FLAGS_NO_IO_THRU_MDS, the client
keeps reads and writes off the MDS when it has no layout segment for
them.  Reads and writes handle that differently:

 - Reads test the inode's NFS_INO_NO_IO_THRU_MDS bit, wait a second
   between attempts, and honour io_maxretrans on soft mounts.

 - Writes test a bit on the layout header and return -EAGAIN.
   nfs_writepages() resends at once, so a writer spins for as long as
   there is no layout.  Once the header is freed the bit is gone and
   writes go through the MDS, and ff_layout_pg_init_write() sends them
   there whenever pnfs_generic_pg_check_layout() drops an invalidated
   segment.

Neither direction uses the MDS when the server has said there is no
layout to give.  After NFS4ERR_LAYOUTUNAVAILABLE, RFC 8435 says the I/O
is to go to the MDS (section 5.1.1).  Today reads wait and writes spin
until the 120 second fail bit expires, then send a LAYOUTGET that can
fail the same way.

Patch 1 has writes test the inode bit in both places, and paces
nfs_writepages(): the first resend after -EAGAIN is immediate, then
data-integrity writeback waits a second before each resend and other
writeback leaves the folios dirty.  Patch 2 removes the header bit,
which nothing tests after patch 1.  Patch 3 sends reads, writes and the
resend after a data server error through the MDS while the fail bit for
their iomode is set.  Patch 4 fixes two older MDS-fallback tracepoints
that read the layout header without i_lock, as patch 1 does for the one
it moves.

Patch 3 is how the server sends I/O to the MDS, as Trond described in
the v3 review: the client reports a data server it can't use with
LAYOUTERROR or LAYOUTRETURN, and the server decides whether to answer
the next LAYOUTGET with NFS4ERR_LAYOUTUNAVAILABLE.  The client sends no
other I/O for these files through the MDS.

This is the rest of the v3 series, on top of v6 of "pNFS: layout recalls
and writes that have to be resent":
https://lore.kernel.org/linux-nfs/cover.1796732784.git.bcodding@hammerspace.com/
That series has what v3's 1/5 and 2/5 were for.  Its patch 13 has
nfs_wb_folio() wait and resend a refused folio, its patch 7 is v3's 2/5,
and its patch 8 paces the O_DIRECT resend.

Tested on a KASAN kernel against a reffs MDS that hands out six-way
mirrored flexfiles layouts with FF_FLAGS_NO_IO_THRU_MDS, with knfsd as
the NFSv3 data server, injecting LAYOUTGET errors after a file recall:

 - With NFS4ERR_LAYOUTUNAVAILABLE, reads and writes go through the MDS
   at once, and the data written through the MDS is on every mirror.
   That includes writeback stopped after queueing its first folio, with
   a test-only delay, when the recall and the error arrive: the queued
   folio and the rest go through the MDS.

 - With a retryable error (NFS4ERR_SERVERFAULT) held for 6 to 8
   seconds, fsync retries once a second with no I/O to the MDS.  On
   the base it resends without a pause, or writes through the MDS once
   the layout header is gone.  SIGKILL ends a writer blocked in fsync,
   sync_file_range(SYNC_FILE_RANGE_WRITE) returns 0, and a soft mount
   with io_maxretrans=3 returns EIO after about 2 seconds.  A read of a
   folio that another open context had dirtied waits for the layout,
   flushes the folio to the data servers and returns the data.

 - The recall tests from the series this is based on still pass:
   buffered and O_DIRECT I/O under FSID, ALL and FILE recalls with
   every mirror checked, the O_DIRECT write from an mmap of the same
   file, writeback stopped between folios, and uncommitted UNSTABLE
   data.

Not tested: layouts with a single mirror.

The base is that series on Trond's testing branch at 3e1999173432.

Changes since v4:
https://lore.kernel.org/linux-nfs/cover.1796315321.git.bcodding@hammerspace.com/
 - Rebased onto v6 of the base series.  Nothing conflicted.
 - Patch 1: nfs_writepages() tests for a fatal signal after every
   -EAGAIN, including when the one second wait ran to its end and
   before the first resend.  nfs_wb_folio() got the same change in v5
   of the base series.
 - Patches 2 to 4: unchanged.

Changes since v3:
https://lore.kernel.org/linux-nfs/cover.1795122899.git.bcodding@hammerspace.com/
 - 1/5 (writeback of a locked folio through the MDS) is dropped, and
   pg_allow_mds with it.
 - 2/5 is patch 7 of the base series.
 - Patch 1 (was 3/5): the O_DIRECT changes are gone, since the base
   series paces that resend.  nfs_writepages() waits after any second
   -EAGAIN, so the pg_nolayout descriptor bit is gone too, and the
   first resend is immediate.
 - Patches 2 and 3 (were 4/5 and 5/5): unchanged apart from a comment
   that mentioned pg_allow_mds.
 - New patch 4 (local sashiko review).

Benjamin Coddington (4):
  pNFS/flexfiles: pace writes that have no layout and can't use the MDS
  pNFS/flexfiles: remove the layout-header NO_IO_THRU_MDS bit
  pNFS/flexfiles: use the MDS when the server has no layout to give
  pNFS/flexfiles: emit the pg_init MDS-fallback tracepoints under i_lock

 fs/nfs/flexfilelayout/flexfilelayout.c | 156 ++++++++++++++++---------
 fs/nfs/flexfilelayout/flexfilelayout.h |  16 ---
 fs/nfs/internal.h                      |  10 +-
 fs/nfs/nfs4trace.c                     |   1 +
 fs/nfs/nfs4trace.h                     |   1 +
 fs/nfs/pnfs.c                          |  22 ++++
 fs/nfs/pnfs.h                          |   1 +
 fs/nfs/write.c                         |  15 +++
 8 files changed, 146 insertions(+), 76 deletions(-)


base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
prerequisite-patch-id: d8446204ca935979d3ebf40eeb5a29067de42ff8
prerequisite-patch-id: 760234e6581e855a95da7f1a19d7f392145cf5a2
prerequisite-patch-id: 093d9af6c2f63e9b3729fbb46db83ee1bb859223
prerequisite-patch-id: ddac0bc5e92edf208ee9a0219338f7d9e60df21b
prerequisite-patch-id: c0dffa8eb063f5f074d5e0d02696a46a1ac4d43f
prerequisite-patch-id: 7ca3ab02a2e6feb9f2fb180f08b1db1c54f46d77
prerequisite-patch-id: a1dfade3905aa336e6d6a296a3e056e105041072
prerequisite-patch-id: 30b5addaf02ea29abd0a5e446c35c8b71926ef81
prerequisite-patch-id: 5ceee33bbcd9c04c695adb0a3ceff184797cacd6
prerequisite-patch-id: 3d02a5ce811d297818b0cb44a4ff616feaf4be0b
prerequisite-patch-id: c55c581faa51e0c629eb489dd76e4dfbe53385d0
prerequisite-patch-id: 4aaf839adc8cd8527c3c4e9af881e113e4b8ae0a
prerequisite-patch-id: f06ccfabec5ff32b3a89139a6ec010c3e7ede894
prerequisite-patch-id: 64d6171847787b2db7444a73ae5a686afe8afb0c
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390088;
	b=qeG7BIKPdaDj5Wx7JjmDGFcDBsIfKazIgC6aeD5MwZ3rVZPOGeggU4CKd3bESXPqGUeo
	 Uc2kZvx7r1QPLG8bxxOXRbYK2DyRBzwG3qfTPvBq2DeEPcPXCqOCBnFWsmEgAmKXnFdi9
	 /3ArZJifqLwoN2t441wt76JPI1xoH1LCw/ewoHfNq9nnsatq+XYT2wBW7nwXKYfwGOp49
	 +HbT988lhF1Y58b359BphoSYXWLoG9pDVLg4RA44qwEKMlYKz/O7hafMwsHN+9XL4eGVc
	 e/fQXCd3DjVCesDTE7+3mdst0XU7/hrV7ldZt8pOEX7lt0T/8V6iCmue+4eA3Uccl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390088;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ed7C+61l/5KldcVOFGBYYibQj6rRUqBLg85+c4Nja3s=;
	b=1gyvzFw4/+DE5olVyGW4M1jR1Bw+i44YGrjDBpbVSRx2xGYR+/Rhda52jQT9yFqwUp+d
	 BVdAbWti2vpKtY/foUHWhvttXy3j6DQFc7y8aU+zTxb7IO7Gy8O6wVVO+tgVQr4fLRB3x
	 o6g21t8Fi6pPZa9pFBtQNrz74UrWWOQTB2q4BK9551W/58yIOdcJ6nFpijeU3iItV+l5Y
	 Dltfld4ZbvIJw3SUb9uPA+aQrvtKGl6az6rXAtOlbGLWG9H1mZMSX0D5J6kClSS00oj4q
	 /gcSf8qqPamAv4uXqK/obo59GSvDi1ViFPuSVlnMPwEluOb3zF2SttaxrEm3cJLhf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FqABZj/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026C2606A322;
	Fri,  4 Dec 2026 13:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqABZj/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A8B1F000C2;
	Fri,  4 Dec 2026 13:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390087;
	bh=ed7C+61l/5KldcVOFGBYYibQj6rRUqBLg85+c4Nja3s=;
	h=From:Subject:Date:To:Cc;
	b=FqABZj/8/9y4WTpzI7NdN6WBMBIUbVqG+sPqP0+SaxBiQgUMHA89ijL/k651UFKMb
	 UMT+qvq1Lt7GfJuS3FSXHrl1YguOalHobdIV0XriQvr8yAuRJ48Xd10Ib5WdD+96IX
	 1LhVx2gzVqmjYBm0GxGSDKXoUOyojc1lZ1bI5e2dzprj0kVWwUt8dc0KToXt946WtC
	 VjS1n2AFv3ZFCLKrRaoxrY3E3LUVUK1m+rm8Fth4Xb0sbFhxcc7YKXmdRKcetvN8YV
	 PpiOj0HkHmpXU1fViKhEaHQTD4OJf7+q4v/75JjY5qJvTcflx8h+9l64d1jD4Nu+Lm
	 PO+b+rofAZ7ng==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/6] NFS: rework write congestion control
Date: Fri, 04 Dec 2026 08:14:14 -0500
Message-Id: <20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAMAzAviI9W9AxRP2KeJiu1V6mrKKC+HeLx
 xCSB5SykEJfPJDpFJUtGdRlAfMa0kIo0Rhc5ZraVR4TK15ZDsJ5M62HBdhFH1oOE/vIYOmeieX
 +t8P4vh8jZcL+ZgAAAA==
X-Change-ID: 20261204-nfs-write-congestion-9d4a8fabf4df
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5474; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=gImb+BnISt1onavKvEzWzdHe21Cf96zHcaxZnD2bcmA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEry+GXhq4Ejrr8AaoBURNbc7EytTSNysXiqkS
 LfzZsS34aaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxK8vgAKCRAADmhBGVaC
 FYzhEAC023me56FEzzKZJoCKy2kd8zF4KzKbd35GNgeQTpR8lKCXFoXpvufJrA61fAoq9FAC3bC
 91hBpmLkSHt9ZbnHLx50SSUSFdkSRsrfTrLEDfROdMJ84uDkhjGubf2qtphHYAqritUnorlUCCS
 SOiYKNcIN0KWuAsQ0by8Az5cb8RUZ+EkkkVrpdMhag7iH1HdY8y85smTIq7y+20UkUPW98aJE0w
 fi5OxRDsIBME9hlb0h3lIFgHRS7vO/GoA3hbwp4m4Qsqzv02+zh275NIkmUsT38x7NyYrbYLkU2
 DZj29trk+I8rmmZGbPycvp7TX85mTM6n692bomii7rH2pRrJSvQ12BAbq7wr5biC/l50/djMa7u
 Itff6V5kOO3CHsiIiRBp5CGqrUutM8KElZcvCF/iB0gSClHlAnKzV49StAyhDYg6MMtR/DWQmtx
 xsUg/t7a1lACmV4JM0dMuz9NrDNDo0/V3P1li8975ilzNTCwF+7LoQxfwkcIBhujhPUKyPcnps3
 Z6rQZByTt0o2LnK5zcwJJXFUnTcpArqXNzbWW7pb8/Dox2ts7w1Wk+jmXw2AfbzcYuP0Gm4EhtP
 iMT1rlavXjjN3wBORHjJggB8Q2q4qhal0G8xBAiF7HblwlgP47onBfEB7b30m4CIPo7nSdZOsQ6
 YMZGeA3ECilAYXw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The NFS client limits the quantity of buffered writeback data that is
in flight to a server. Currently this limit has three problems:

- The client keeps the count in struct nfs_server, one for each
  superblock. Each mount of the same server gets a full
  nfs_congestion_kb budget. All pNFS data servers share one count with
  the MDS. If one data server is slow, writers to the other data
  servers also wait.

- The count increases when a folio starts writeback, before the client
  sends the WRITE. The count is in folios, but the limit is in pages.

- nfs_writepages() checks for congestion one time, at entry, and only
  for WB_SYNC_NONE. A writer that passes this check can then send an
  unlimited quantity of data.

After this series, the client counts the bytes in a WRITE RPC when it
sends the RPC. It charges the WRITE to the nfs_client that receives
it. Thus, mounts of the same server share one limit, and each pNFS
data server has its own limit.

The writepages loop then checks for congestion after each folio, for
all sync modes. If a WRITE went to a congested client, the writer
sends its queued requests and then waits. This wait is safe only
because the count includes only the WRITEs that the client sent
(patch 3). Requests that the writer holds in its queue cannot keep the
count high.

Users can see two changes in behavior:

- nfs_congestion_kb sets a limit for each server, not for each mount.
  With pNFS, the total in flight can be the number of data servers
  multiplied by the limit. The VM dirty limits continue to control the
  total.

- WB_SYNC_ALL writers (fsync, close, sync) also wait for congestion.
  But close() under a write delegation should not wait for congestion
  that other files cause. For this case, the new nfs_flush_nowait()
  starts writeback, stops at congestion, and queues the remaining data
  on a work item.

Results
-------
Client: 80 CPUs, 256GB RAM. Server: knfsd with 64 threads, exporting
XFS on NVMe. Link: 25GbE, 0.16ms RTT. NFSv4.2, wsize=1M. The default
nfs_congestion_kb on these hosts is 256MB. Each number is the mean of
5 runs, for the base kernel ("stock") and with this series:

                                                 stock    series
  fio 4k random write [1]
    throughput                                482MB/s   486MB/s
    max WRITE data in flight                   39.8GB     256MB
    max data under writeback                   42.2GB     9.0GB
  write + fsync, 1 x 16GB                     813MB/s   818MB/s
  write + fsync, 4 x 4GB                      979MB/s   976MB/s

  Link shaped to 2Gbit. A 64GB streaming writer on one mount, and a
  64KiB create/write/fsync/close loop on a second mount of the same
  server:
    files/s                                       3.8      15.8
    OPEN p99                                    405ms     129ms
    fsync p99                                   300ms      84ms
    max data under writeback                     44GB     1.1GB
  With both on the same mount, files/s went from 3.2 to 15.8 and OPEN
  p99 from 459ms to 118ms.

  With a knfsd changed to grant a 1GB space_limit, so that close()
  under a write delegation only starts writeback (patch 6):
    close() of a 1GB file                       3.3ms     1.1ms
    close() of a 4GB file                        13ms     1.0ms
    1GB file closed while a streaming writer
    runs: time until another client reads it     4.4s     0.43s

The costs are small:

- With an unmodified knfsd, which sends a space_limit of 0, close()
  of a large file is 3-5% slower (1GB: 1.18s to 1.24s). Patches 1-3
  alone show the same cost.

- With the 1GB space_limit and no other load, the time from close()
  until another client could read a 1GB file grew by ~20ms (0.37s to
  0.39s).

[1] The fio job from commit 2f1f31042ef0 ("nfs: Block on write
    congestion").

This patchset is a prerequisite for a follow-on patchset that I'll be
sending soon that will rework close() and delegation handling to be more
performant and CTO-friendly. That should help recover any performance
costs that we see from this series.

Please consider this for v7.6!

---
Jeff Layton (6):
      NFS: add tracepoints for write congestion
      NFS: move write congestion state to struct nfs_client
      NFS: charge write congestion at RPC submission, per target client
      NFS: throttle writeback in the writepages loop, for all sync modes
      NFS: document write congestion control and nfs_congestion_kb
      NFS: add nfs_flush_nowait()

 Documentation/admin-guide/nfs/nfs-client.rst |  46 ++++
 fs/nfs/client.c                              |   4 +-
 fs/nfs/internal.h                            |  10 +
 fs/nfs/nfs4file.c                            |   5 +-
 fs/nfs/nfstrace.h                            | 103 +++++++-
 fs/nfs/pagelist.c                            |   8 +
 fs/nfs/write.c                               | 373 ++++++++++++++++++++++++---
 include/linux/nfs_fs.h                       |   2 +
 include/linux/nfs_fs_sb.h                    |  16 +-
 include/linux/nfs_page.h                     |   2 +
 include/linux/nfs_xdr.h                      |   3 +
 11 files changed, 533 insertions(+), 39 deletions(-)
---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261204-nfs-write-congestion-9d4a8fabf4df

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998017;
	b=rCGpIGJ21LMktk1nwqqfV6IubBU7cdXNFEd8f4TPKvX2dx/1p92mXS3+Fo/Dv7k+NdNU
	 Q4h4q9057c9CG+3iwy5dUxz2tp6gvdHkLLtBlt5S8WS8VQCkNi9gnRbQTXcI5KqvPF7xJ
	 bp9En9UA9rProEdDcR4XrgJYc69road7Y3ONxs7s91DndwbHnNiYMcx11imVe15j6bEAW
	 g1tCEHC92fmezgw3eyKr/wjM87/+v/3Ay9lAuqo0GyGrYTXhKcnv14voIiVUaOv9fTouP
	 GDMntszKJjX64WTpghG+X9r5wJMVWJu5xaAd3Pb2SZ9q+bJml92Vok4b++M9jn6qJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998017;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rSyw75hg6VFPttOjf7TJQVhfqv+d/8WJSLu6nNLhe/Y=;
	b=hsz9W4EHWr1p9UmcACp9AWiHNksZ9EHdwiGQ8uH8xuheSuSWXMqDJUbfVZjCtpxkJ3Fg
	 q+JDqNaXRIt7az5o5CAn+bqBYHsrS4hzbNYUUQoMAKfKa2TWGCm558Xicct3NHWs1qfCh
	 xbJHXAcqwUEPl39bLIM0Q6nNoe/34FPEk9UeIebr5DC/0LDmZJl+AStcxX1xN4bwxxsJg
	 p5mMOv4wFrMiXpnCPszwfwr1SiauCduXSMvzoVKCbU9+I/Cj0X0upK5dl4klNxa3L9Wgh
	 OJzcCQdy7C9keVlisRrAZ8wGlXGCOmkg4K1k2CWn6hprmgvM0+u6V0t3zDs3umSkoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxvEfPIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D64606A68D;
	Fri, 11 Dec 2026 14:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxvEfPIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2951F00A07;
	Fri, 11 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998016;
	bh=rSyw75hg6VFPttOjf7TJQVhfqv+d/8WJSLu6nNLhe/Y=;
	h=From:Subject:Date:To:Cc;
	b=mxvEfPIxJLDWmxgoSuaFbYHenUNUpcF4QL/0qDOI4X5o9yrkJFkpTgBHRzDE4UIZF
	 yIUzqXjNrKeZjrf834EjK8KhyzyOdAaCtkJgsizULS2OyTgz6f3AI6oDiV1zw/zMvs
	 w+4FJoTiX6xNFOHfsUaLGUMj7NhKN3J+kCSt++PFUiU0ue5kZzdnty6MlrI+ggDkXY
	 9N+8DC7EroKFY5SKLX1k/5W7wEP9ho9UMr2nPuiuLy0qtkPesbklF1wjIyWelVqrKp
	 AnWxZ7o+jqYEu+Icoqm7wOozKBm/78HoKjKuh8L/CJcHY+aswN//UbBmcHaWwSDidz
	 uWfSYQEs6aqXw==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v2 00/23] NFS: rework write congestion control and
 delegation handling
Date: Fri, 11 Dec 2026 09:06:06 -0500
Message-Id: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNQQ6CMBBA0as0s2ZM21QCrLyHYYHtFCaa1kwJa
 kjvbuQCbv/i/R0KCVOBQe0gtHHhnGBQtlHglynNhBxgUGC1bY3VDlMs+BJeCX1OM5WVc8I+uKm
 L0y26EKFR8BSK/D7Y69goWLisWT7HZTO/+gfcDGqMuvXBh3Nnenu5kyR6nLLMMNZav6rAAhm5A
 AAA
X-Change-ID: 20261204-nfs-write-congestion-9d4a8fabf4df
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=20246; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=YT5zfmnRYq93SREFbpcXn4r1cyLSQzl7rBz1IVk0vOg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHANygIpq5yLa0ouJxBLDRZqM+ishRUAGCIVTt
 l6o6gupo7+JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDcgAKCRAADmhBGVaC
 FYwKEADEuiE5RDt1lxu0me0SVgtwFbHKucVc7EUJzS5f41VVEyp/aLVqiSYhbXAcALBPdSMrCDT
 XLKKYXEGc50XYgVR+mRAPE7BfUNO7t73f3M011PXejDTCFDUqMvPxGDJDVQaaOMdicXb9OrhZJ9
 EXoH3eWkHewFfZTKlCSwyyZQ9to3ZhEVUSo+wLjsY4ASEixidZ39nyl3Ozyoul8FgbRztlYgk72
 sBcfJJ8RtFAJlX5Xp9YByZeuCOgG7/rZNjIqRWfpQuYSMBVDm6LiI6iJ1zg9G6ppaGYylegSJtC
 Eq+eHMuqxKlKiaM+78jOJdy0vN/5XaN+/tPWOa0mqr8nlKib+QaJ2u5hk5pZmMQ1V1JnzO70EU2
 Pw5/Y/xTdIZ/AW0J5tCPGuMZo1bnJX8w7wOkD1RgapC/V4oKxAWKdl0suj8IFgT3ph7ZkWol5ZK
 PD+AjJULkr2inG4kSm+Ds8lyE41jf1vHtL/v4zKDMq3Gt45FYaoWYx5DHfOMV0NKCGSAIvmC1Aw
 nZp/DlquqV06dSujF5Uz3L+KHp1wL3VJMR3nbrKVE3f+fviSp4O33pfD1s2TvePpabPFf7Y6pFW
 R+KGNh9yDcs/tqDloK5Ao/h9aMTFM4eMozz/nFxjryKpNwNyW0o6228h3FlVLyR5T/sbPBieY+5
 Ncvmu74xA2qcJ3w==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This series has five parts. They are posted together because the later
parts depend on the earlier ones, and because they touch the same code,
but each part can be reviewed and merged on its own:

- Patches 1-2: fixes for delegated attributes. Patch 1 is a
  prerequisite for patch 23: once close() no longer waits for
  writeback, WRITEs can still be in flight after close() returns, and
  the bug that it fixes becomes easy to hit. Patch 2 is independent.
  Both can also go in on their own.
- Patches 3-9: a rework of write congestion control. v1 of this
  series had only this part, without patch 4. Patch 4 is a fix for an
  existing LOCALIO bug, which the congestion rework makes worse. I
  posted it on its own before [2], but the congestion rework depends
  on it, so it is now part of this series.
- Patches 10-16: changes so that a delegated mtime and a held write
  delegation don't make stat(), unlink() and rename() wait for
  writeback.
- Patches 17-22: the return of a write delegation waits until the
  data written before the last close() is on the server, so that
  close-to-open consistency holds. This fixes an existing bug with
  servers whose space_limit lets the client cache the data.
- Patch 23: close() under a write delegation no longer waits for
  writeback, even when the server sends a space_limit of 0 (as knfsd
  does). It comes last, so that close-to-open consistency holds at
  every point in the series.

Delegated attribute fixes (1-2)
-------------------------------
- Patch 1: the CLONE reply is applied with an attribute barrier when
  the client holds a delegated mtime, so a GETATTR reply that the
  server sent while the CLONE was in flight can't overwrite it.
- Patch 2: refresh the delegation's change attribute when the
  delegation is reclaimed.

Patch 1 is a prerequisite for patch 23. With knfsd, close() under a
write delegation now returns while WRITEs for the file can still be
queued or in flight. Without patch 1, a CLONE can race with the WRITEs
of the flush that close() started, and their replies could overwrite
the attributes from the CLONE reply.

Write congestion control (3-9)
------------------------------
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

Patch 4 fixes an existing LOCALIO bug: when LOCALIO cannot start an
I/O, the request leaks, and its folios stay under writeback. With this
series the leaked request would also keep its congestion charge, so
LOCALIO now sends such a request over RPC instead.

After this series, the client counts the bytes in a WRITE RPC when it
sends the RPC. It charges the WRITE to the nfs_client that receives
it. Thus, mounts of the same server share one limit, and each pNFS
data server has its own limit.

The writepages loop then checks for congestion after each folio, for
all sync modes. If a WRITE went to a congested client, the writer
sends its queued requests and then waits. This wait is safe only
because the count includes only the WRITEs that the client sent
(patch 6). Requests that the writer holds in its queue cannot keep the
count high.

Users can see two changes in behavior:

- nfs_congestion_kb sets a limit for each server, not for each mount.
  With pNFS, the total in flight can be the number of data servers
  multiplied by the limit. The VM dirty limits continue to control the
  total.

- WB_SYNC_ALL writers (fsync, close, sync) also wait for congestion.
  But close() under a write delegation should not wait for congestion
  that other files cause. For this case, the new nfs_flush_nowait()
  (patch 9) starts writeback, stops at congestion, and queues the
  remaining data on a work item.

stat(), unlink() and rename() under a write delegation (10-16)
--------------------------------------------------------------
- Patch 10: under a delegated mtime, the client keeps the timestamps
  itself, so the flush in nfs_getattr() is only opportunistic. It now
  uses nfs_flush_nowait(), and a stat() no longer waits for write
  congestion.

- Patches 11-16: after close() under a write delegation, WRITE and
  COMMIT requests can still be queued or in flight, and they pin the
  dentry. unlink() then silly-renames the file, and "rm -rf" of the
  directory fails with ENOTEMPTY (generic/154 and generic/155 fail
  with patch 23 alone). If the name is the file's last link, no file
  is open on it, and the client holds a write delegation, the client
  now discards the file's cached data instead, as a local filesystem
  does. It holds the delegation until the REMOVE is done, so that no
  other client can hard-link the file in between. rename() over such
  a file is handled the same way.

  Patches 11-12 add a helper that drops a file's cached writes without
  waiting for I/O in flight. Patches 13-14 let the client hold a write
  delegation across a REMOVE or RENAME, and give it back if the server
  answers NFS4ERR_DELAY. Patches 15-16 use them in unlink() and
  rename().

Write delegation returns and close-to-open consistency (17-22)
--------------------------------------------------------------
When the client returns a write delegation, it doesn't wait for
writeback of the file's dirty data. A recalled delegation holds the
other client's OPEN off with NFS4ERR_DELAY until DELEGRETURN, but the
data written before the last close() may still be dirty or in flight
at that point. After an LRU, watermark or CB_RECALL_ANY return, a
later OPEN on another client isn't held off at all. Either way, that
client can read stale data, which breaks close-to-open consistency
(CTO). Today this happens with servers whose space_limit lets the
client cache the data, because close() then only starts writeback.

- Patch 17 counts the write requests of a file in two parts: those
  made before the last close() under a write delegation, and those
  made since, by a generation number that close() bumps. A request
  leaves the count once its data is on the server: written FILE_SYNC
  or committed, as close() without a delegation would leave it.
  struct nfs_page grows from 96 to 104 bytes on 64-bit.

- Patch 18 starts writeback when the state manager returns a write
  delegation and data written before the last close() isn't on the
  server yet. Data written since then, through a file that is still
  open, is owed nothing until that file is closed. It uses the
  nfs_flush_async() work item from patch 9, so the writeback is
  throttled and waits out congestion without holding a worker.

- Patch 19 adds nfs_flush_notify(), which starts that writeback and
  reports when the data written before the last close() is on the
  server. Nothing waits for it: WRITE and COMMIT completions keep the
  writeback and the COMMITs going.

- Patch 20 holds the return until that report. A close() and a return
  that race are ordered under the delegation's lock: either the return
  sees the data of the close(), or the close() sees the return and
  flushes, as it does without a delegation. While the return is
  pending, new opens on this client go to the server. The wait is
  bounded at two thirds of a lease period, so that the server does not
  revoke the delegation. On a nocto mount, the client starts the
  writeback but does not wait for it.

- Patch 21 makes that writeback ignore congestion when the server
  recalled the delegation, since another client is waiting for it.
  Its WRITEs are still counted, so other writers wait for them. LRU,
  watermark and CB_RECALL_ANY returns stay throttled.

- Patch 22 adds tracepoints for deferred returns. One of them fires
  when a return goes ahead at the deadline, which can break CTO for
  that file.

close() under a write delegation (23)
-------------------------------------
Today, close() of a file under a write delegation writes back,
COMMITs and waits whenever the outstanding requests exceed the
delegation's space_limit. knfsd sends a space_limit of 0, so with
knfsd a write delegation gives close() no benefit. Patch 23 makes
close() under any write delegation call nfs_flush_nowait(), as it
already does when the space_limit lets the client keep the data
cached. With patches 17-22, CTO still holds.

Results
-------
Client: 80 CPUs, 256GB RAM. Server: knfsd with 64 threads, exporting
XFS on NVMe. Link: 25GbE, 0.16ms RTT. NFSv4.2, wsize=1M. The default
nfs_congestion_kb on these hosts is 256MB. "stock" is the base kernel,
and "all" is the whole series. The two kernels were measured on the
same hosts within one day. A second stock run of some of the tests,
after the series, gave the same results.
The numbers are from an earlier version of the series. In it, "all"
also had a patch that bumped i_version when the client stamped a
delegated c/mtime, and the return of a write delegation waited only
until no data of the file was dirty or under writeback, not for the
COMMITs.
Each number is the mean of 5 runs:

                                                 stock       all
  fio 4k random write [1]
    throughput                                571MB/s   584MB/s
    max WRITE data in flight                   38.3GB     256MB
    max data under writeback                   41.6GB    11.0GB
  write + fsync, 1 x 16GB                     814MB/s   816MB/s
  write + fsync, 4 x 4GB                      969MB/s   968MB/s

  Link shaped to 2Gbit. A 64GB streaming writer on one mount, and a
  64KiB create/write/fsync/close loop on a second mount of the same
  server:
    files/s                                       4.1        15
    OPEN p99                                    366ms     106ms
    fsync p99                                   325ms      87ms
    max data under writeback                     44GB    0.65GB
  With both on the same mount, files/s went from 4.6 to 15 and OPEN
  p99 from 282ms to 109ms.

  With a knfsd changed to grant a 1GB space_limit, so that close()
  under a write delegation only starts writeback:
    close() of a 1GB file                       3.1ms     1.0ms
    close() of a 4GB file                        13ms     1.1ms
    1GB file closed while a streaming writer
    runs: time until another client reads the
    new data                                     7.2s     1.06s
  (The stock time varied from 1.9s to 15.3s between runs.) On stock,
  the other client opens the file in 0.1s, but reads stale data until
  that time, which breaks close-to-open consistency. This happens also
  with no other load: for a 1GB file, it read stale data for 0.37s.
  With the whole series, the first OPEN on the other client returns
  when the data has been written back, and the client then reads the
  new data. This was true in all of the runs.

  Unmodified knfsd (space_limit of 0):
  1 thread, create/write/close
    64KiB files/s                               2,170     3,136
    1MiB files/s                                  583     1,120
    close() p50, 64KiB files                   0.26ms     4.0us
  close() of a 1GB file                         1.26s     1.0ms
  close() of a 4GB file                         4.83s     1.0ms
  4GB file, close() until writeback ends        4.85s     3.52s

  With the series before patches 17-22 (measured separately), under a
  write delegation:
    stat() of a file with 4GB not yet written back              4ms
    rm of 4 x 4GB files right after close()                  0.66s
    (about 7.5GB of their data was never sent to the server)

The costs of the whole series:

- Two 8GB streaming writers with fsync were about 4% slower. In a
  separate set of 10 runs each on one day, stock wrote 914MB/s on one
  mount and 917MB/s on two mounts of the same server, and the whole
  series 877 and 876MB/s. The cost does not depend on the limit: with
  nfs_congestion_kb set to 64MB, 1GB or 4GB, the series wrote
  875-906MB/s. In this test, all 16GB of data fits under the dirty
  limit, and stock has up to 16GB of WRITE data in flight. The
  congestion patches alone gave a similar result in the earlier runs
  below (914 to 883MB/s). With 32GB for each writer, there was no
  difference with any of these limits.

- When the server recalls a write delegation because another client
  opens the file, the OPEN on that client now waits until the data is
  on the server. In the tests, this writeback took 90-450ms for a file
  of 256MB to 1GB. The other client retries an OPEN that gets
  NFS4ERR_DELAY after 0.1s, 0.3s and 0.7s, so its OPEN took 0.31s for
  a 256MB file and 0.72s for a 1GB file, instead of 0.1s. While a
  streaming writer ran on the first client, it took 1.1-1.3s for a
  1GB file. For comparison, close() of a 1GB file on stock with a
  space_limit of 0 takes 1.26s. These runs did not wait for the
  COMMIT, which the return now also waits for, so with knfsd the OPEN
  can take longer by the time the server needs to sync the file.

- The writeback for a recall ignores the congestion limit. For a 1GB
  file, up to 880MB of WRITE data was in flight to the server instead
  of 256MB. These WRITEs are counted, so other writers to the server
  wait until the count is below the limit again.

- With a space_limit of 0, the OPEN p99 in the create/write/close loop
  of 1MiB files went from 0.42ms to 1.2ms. The probable cause is that
  the writeback which close() no longer waits for overlaps the next
  OPEN.

An earlier pair of runs measured stock against patches 3-9
only. These runs are not comparable with the numbers above, because
the CPU turbo setting and other system software on the hosts changed
between the two pairs. The costs of the congestion patches alone were
small:

- A single-threaded create/write/close loop of 64KiB files completed
  3-6% fewer files/s in different sets of runs. This is about one
  standard deviation, and the per-run ranges overlap. With 1MB files
  there was no difference. Patch 23 more than recovers this.

- With a knfsd changed to grant a 1GB space_limit and no other load,
  the time from close() until another client could read a 1GB file
  grew by ~20ms (0.37s to 0.39s).

[1] The fio job from commit 2f1f31042ef0 ("nfs: Block on write
    congestion").
[2] https://lore.kernel.org/r/20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org

Please consider this for v7.6!

---
Changes in v2:
- New patches 1-2: delegated attribute fixes
- New patches 10-16 and 23: stat(), unlink(), rename() and close()
  under a write delegation (patch 23 was posted on its own before)
- New patches 17-22: the return of a write delegation waits until the
  data written before the last close() is on the server, so that
  close-to-open consistency holds. Patch 23 now comes after them
- New patch 4: LOCALIO sends an I/O over RPC when it cannot start it
  locally, instead of leaking the request and its congestion charge.
  It was posted on its own before [2]. Since then, as Ben Coddington
  suggested, such a WRITE is sent FILE_SYNC, because a COMMIT through
  LOCALIO would return a different write verifier
- Tracepoints: remove a padding hole; also mark NFSv4.1 data servers
  as DS
- Keep the byte count in 64 bits, so that it cannot overflow on
  32-bit
- Background writeback also waits after its last WRITE, so writeback
  of many small files cannot bypass the limit (but not if that WRITE
  could not be sent)
- Return WRITE submission errors from the throttle, do no more passes
  after a fatal signal, and don't let a saved error hide the signal
- nfs_flush_nowait(): use a dedicated unbound workqueue, drained at
  module exit; use tagged writeback; no wait after the last WRITE.
  Write back through filemap_flush(), so that the bdi bandwidth
  estimate is kept. A work item that meets congestion waits on the
  client's waitqueue and is queued again by the wakeup, so it does
  not hold a worker
- Docs: state what the count includes more precisely; add server
  address and TLS to the client sharing rules; NFSv4.1 data servers
  can share a client with the MDS; document that soft and hard mounts
  of a server share one limit, and that NFSv4 trunking joins mounts
  whatever their address, transport or TLS settings
- Correct the overshoot bound in the patch 7 changelog
- Rebase from v7.4-rc2 to v7.4-rc5, and re-measure the results on
  the new base, with stock and the whole series run on the same day
- Link to v1: https://lore.kernel.org/r/20261204-nfs-write-congestion-v1-0-f06cdcd58192@kernel.org

---
Jeff Layton (23):
      NFSv4.2: keep the attribute barrier when applying a CLONE reply
      NFS: refresh the delegation's change attribute on reclaim
      NFS: add tracepoints for write congestion
      NFS: fall back to RPC when LOCALIO can't start an I/O
      NFS: move write congestion state to struct nfs_client
      NFS: charge write congestion at RPC submission, per target client
      NFS: throttle writeback in the writepages loop, for all sync modes
      NFS: document write congestion control and nfs_congestion_kb
      NFS: add nfs_flush_nowait()
      NFS: don't block in getattr's flush under a delegated mtime
      NFS: add a nonblocking mode to nfs_lock_and_join_requests()
      NFS: add nfs_discard_folios()
      NFSv4: allow a write delegation to be held across a REMOVE or RENAME
      NFSv4: give a held delegation back when REMOVE or RENAME gets NFS4ERR_DELAY
      NFS: discard the data of an unlinked file instead of silly-renaming it
      NFS: discard the data of a file that rename() replaces
      NFS: count an inode's requests by close generation
      NFS: start writeback when a write delegation is returned
      NFS: add nfs_flush_notify()
      NFS: write back before returning a write delegation
      NFS: don't throttle the writeback that a recall waits for
      NFS: add tracepoints for delegation returns that wait for writeback
      NFS: ignore the write delegation space_limit on close()

 Documentation/admin-guide/nfs/nfs-client.rst |  78 +++
 fs/nfs/callback_proc.c                       |  12 +-
 fs/nfs/client.c                              |   4 +-
 fs/nfs/delegation.c                          | 536 ++++++++++++++++--
 fs/nfs/delegation.h                          |  22 +-
 fs/nfs/dir.c                                 | 144 ++++-
 fs/nfs/inode.c                               |  15 +-
 fs/nfs/internal.h                            |  28 +
 fs/nfs/localio.c                             |  27 +-
 fs/nfs/nfs42proc.c                           |   9 +-
 fs/nfs/nfs4_fs.h                             |   2 +-
 fs/nfs/nfs4file.c                            |  12 +-
 fs/nfs/nfs4proc.c                            |  34 +-
 fs/nfs/nfs4trace.h                           |  62 ++
 fs/nfs/nfs4xdr.c                             |  31 +-
 fs/nfs/nfstrace.h                            |  92 ++-
 fs/nfs/pagelist.c                            |  22 +-
 fs/nfs/write.c                               | 814 +++++++++++++++++++++++++--
 include/linux/nfs_fs.h                       |  22 +
 include/linux/nfs_fs_sb.h                    |  16 +-
 include/linux/nfs_page.h                     |   3 +
 include/linux/nfs_xdr.h                      |   7 +-
 22 files changed, 1836 insertions(+), 156 deletions(-)
---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261204-nfs-write-congestion-9d4a8fabf4df

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


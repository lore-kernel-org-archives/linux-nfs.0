Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597995;
	b=c9guVtYZ/JXNKMS57oypyXF7qgrJT7B/s64kk1BJdrIjkSOaDhhSaC9DGdiSiE0M//Ws
	 JgjUCpuaiCHLUXb3t6ftfdxO95QJ3bFM9mGwEn2mowGHskZzKI6HC91WKuZ4t0MvEXucx
	 rA+m8YZEUzxy6ykt7zTrQlT9gqrN6W0t8aTLrKMtHqr5EmvjKJQd9RxGF01m8IlgQughN
	 wQQ65lfKnmTkVA0zd9dHoV/+du6lilS5j7lN5XcYs+O/LQtTzklPldp20IZKOLCuqpzlf
	 Y3Bq/jMenYbhK6zO0w2bYiQ/FCHhWqVbgt65GYDPUpcmJ/YH6MlBqqgrmWScYi3cRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597995;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UJCfozF4p1whOhcg1AX6+Sf4sTJzlzs6mDMY8ja4G5c=;
	b=hv478y8W9aSPPVWYRslmw4UbphFmXqyn6S2/CaakRQhvBmTudRK5PkdXZ7C5z9crxx4h
	 /pfbX0/L20FrPGNxJOvwbAc/T6zmvpa20rI0PrBxNCrTEdoCgCRkSB7lod7FLIHnR1tdW
	 IUqvEoTYzj9n7zZiSQNmpOPEqueFrBxO+UJDfKWm3u/XNOwsDRKL0tdtP+irqbmh81Vh4
	 hLlpgeP99acl5xb6mVJv1MAg+3340lYAT2/OWF6jfHfhaIIniVZ1ymS09SHJagjDjdMY1
	 Kmpic0D88zXqgGJp+oakwgkOnbMkYiPP9OR/wex3w1sgjs7XBQH6X7aXc+mxLhNSdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnpXuiPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC995606A691;
	Fri, 18 Dec 2026 12:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnpXuiPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C831F000DA;
	Fri, 18 Dec 2026 12:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597995;
	bh=UJCfozF4p1whOhcg1AX6+Sf4sTJzlzs6mDMY8ja4G5c=;
	h=From:Subject:Date:To:Cc;
	b=MnpXuiPcjLdbJor8fgPN7us1XKaF47DkwwJzaFQQaALALbgcqI7Uy1gfwhJJDJUoe
	 W8n6tfshe+1z+3VD4RaOM4+MngeGGpAfSVWid+ITi0oqeCiKLDMX5WdSBgtTXJ436B
	 080/f4KGvmJ4dBS3qz7RjeAz31M3R5Cf5DEbK5sRtyGI32InQ/mlqSJWXgDDkUkdTs
	 bal1QYdJK17pGenLh7c0aQvWd5IJh0GGOJ0bpdY1SxLAJKN3heyEEM6WnXmzhCjgn2
	 vAMPlqkhCiG1siKCIDU7+6dVbfU29c0SwyQhu1QE0WvSYSlVlLMNuMDUjCES+Cv19P
	 F8WAIN8brP5aQ==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v3 00/26] NFS: rework write congestion control and
 delegation handling
Date: Fri, 18 Dec 2026 07:46:09 -0500
Message-Id: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNsQ6CMBCA4VdpbuZMWwsRJt/DONT2ChdNa1qCG
 sK7G5h0MK7/8P0zFMpMBToxQ6aJC6cIndhXAtxgY0/IHjoBWupGaWkwhoKPzCOhS7GnMnKK2Hp
 jD8FegvEBKgH3TIGfG3s6VwIGLmPKr+0yqbX+ASeFEoNsnHe+PqhWH6+UI912KfewipP+UJT6o
 WiU6Mm5VjfO1oa+lGVZ3oVIpUz/AAAA
X-Change-ID: 20261204-nfs-write-congestion-9d4a8fabf4df
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=25979; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=aI7sHcSjnGXlydQpH8CO7+13cPvnRjaHwbGjA4cLsJ4=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsfPZ+1rQoG7suWCDfwU9xOcNjRlpL/181sF
 gawxc9K+16JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrHwAKCRAADmhBGVaC
 FVZrD/93X7Fu1uakKI5kSXP+K62VegKW3P7e1Sw8d+0dfR7fzX90L+RMnh6Aup3E2D0w8/BYkp+
 qG+CIA4O1qBj52Al0clLCZcV36K6nYqT6kCzD/qm8fXMuVP/hji4pRxV2xoK2GjepSawdIlLD5c
 +khmPIN3+a2XK9ddszAMIBaINMCv+zlEDS06lpBN21VGWMZm/Y4DPC9NbH3VZIzlRaYtak3jzqd
 kvHnlWwYHwwZIJK/F7ENEZeeZ4I9XdRfsM6TDySVkTI7oiZurwu/QiNxuNp5Q+3PtqU7ypuV3Gn
 6delP7r8j50/qryKA9EhkDnDelaLJKhfU7+GHzBRUAi8DA5YtaBagprdOFIXViqNU0NmN6OVK0W
 vzyFna0sSQX8BvjpJLihRLX3v+cBwjreKbzsCeB51hjPXrROdY4LxmyYvK3EX0lm8oxL4bardcI
 BFaqx09beVsD7E01LNiDDrhzWS1AJ7X/ozXaa8QUD6+D+Xh3sEZkVtePkJ3JlbGO5EcDM0ad/c1
 CkQjdn6scY9IizK1JdWwvQjmjeFKeWO2olLew+zYV5gGW4+TGbOqOJs7pzGk5C3vLe7s4X+E0au
 to2DtUkSQH6Fv0Gq/9EEJGl2XzjnUX+XJu0+AEj/gjK16Tr6fRTWAky+OHYdvx5Ai4KEwq9qwHJ
 HdvUciUW1Ofg9FA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This series has five parts. They are posted together because the later
parts depend on the earlier ones, and because they touch the same code,
but each part can be reviewed and merged on its own:

- Patches 1-8: a rework of write congestion control. v1 of this
  series had only this part, without patches 1 and 3. Patch 1 is Tim
  Menninger's fix to count the pages of a large folio instead of one
  per folio, which he posted on its own [3]. It comes first because it
  should go to stable; patch 5 later replaces the code that it
  changes. Patch 3 is a fix for an existing LOCALIO bug, which the
  congestion rework makes worse. I posted it on its own before [2],
  but the congestion rework depends on it, so it is now part of this
  series.
- Patches 9-12: fixes for delegated attributes. Patch 9 is a
  prerequisite for patch 26: once close() no longer waits for
  writeback, WRITEs can still be in flight after close() returns, and
  the bug that it fixes becomes easy to hit. Patches 10-12 are
  independent. All four can also go in on their own.
- Patches 13-19: changes so that a delegated mtime and a held write
  delegation don't make stat(), unlink() and rename() wait for
  writeback.
- Patches 20-25: the return of a write delegation waits until the
  data written before the last close() is on the server, so that
  close-to-open consistency holds. This fixes an existing bug with
  servers whose space_limit lets the client cache the data. The cost
  is a slower OPEN on a client that recalls the delegation: it now
  waits for the writeback and the COMMIT (see Results).
- Patch 26: close() under a write delegation no longer waits for
  writeback, even when the server sends a space_limit of 0 (as knfsd
  does). It comes last, so that close-to-open consistency holds at
  every point in the series.

Write congestion control (1-8)
------------------------------
The NFS client limits the quantity of buffered writeback data that is
in flight to a server. Currently this limit has three problems:

- The client keeps the count in struct nfs_server, one for each
  superblock. Each mount of the same server gets a full
  nfs_congestion_kb budget. All pNFS data servers share one count with
  the MDS. If one data server is slow, writers to the other data
  servers also wait.

- The count increases when a folio starts writeback, before the client
  sends the WRITE. The count is in folios, but the limit is in pages
  (patch 1 fixes this part).

- nfs_writepages() checks for congestion one time, at entry, and only
  for WB_SYNC_NONE. A writer that passes this check can then send an
  unlimited quantity of data.

Patch 3 fixes an existing LOCALIO bug: when LOCALIO cannot start an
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
(patch 5). Requests that the writer holds in its queue cannot keep the
count high. The wait is bounded where the WRITEs that keep the client
congested may not be the writer's own: on a soft mount, by the mount's
own RPC timeout, so that a hard mount of a dead server can't hang it,
and in integrity writeback, to a second at a time.

Users can see two changes in behavior:

- nfs_congestion_kb sets a limit for each server, not for each mount.
  With pNFS, the total in flight can be the number of data servers
  multiplied by the limit. The VM dirty limits continue to control the
  total.

- WB_SYNC_ALL writers (fsync, close, sync) also wait for congestion,
  a second at a time. But close() under a write delegation should not
  wait for congestion that other files cause. For this case, the new
  nfs_flush_nowait() (patch 8) starts writeback, stops at congestion,
  and queues the remaining data on a work item.

Delegated attribute fixes (9-12)
--------------------------------
- Patch 9: the CLONE reply is applied with an attribute barrier when
  the client holds a delegated mtime, so a GETATTR reply that the
  server sent while the CLONE was in flight can't overwrite it.
- Patch 10: refresh the delegation's change attribute when the
  delegation is reclaimed.
- Patch 11: when a CB_SEQUENCE names a referring call that is still in
  flight after half a second, answer NFS4ERR_DELAY, as intended,
  instead of processing the callback. Until now, a CB_GETATTR could be
  answered with the attributes from before the referring call.
- Patch 12: under a delegated mtime, send an explicit time from
  utimensat() to the server in the SETATTR, instead of setting it only
  in the client's inode. The server applies times that the client
  reports under the delegation only when they move forward (RFC 9754,
  section 5), so a time in the past, as from "touch -t", "cp -p" or
  tar, was lost. This fixes generic/258 when the server grants
  OPEN_DELEGATE_WRITE_ATTRS_DELEG. A CB_GETATTR reply that races with
  the SETATTR can still report the old times; a server must not let
  that reply undo the SETATTR.

Patch 9 is a prerequisite for patch 26. With knfsd, close() under a
write delegation now returns while WRITEs for the file can still be
queued or in flight. Without patch 9, a CLONE can race with the WRITEs
of the flush that close() started, and their replies could overwrite
the attributes from the CLONE reply.

stat(), unlink() and rename() under a write delegation (13-19)
--------------------------------------------------------------
- Patch 13: under a delegated mtime, the client keeps the timestamps
  itself, so the flush in nfs_getattr() is only opportunistic. It now
  uses nfs_flush_nowait(), and a stat() no longer waits for write
  congestion.

- Patches 14-19: after close() under a write delegation, WRITE and
  COMMIT requests can still be queued or in flight, and they pin the
  dentry. unlink() then silly-renames the file, and "rm -rf" of the
  directory fails with ENOTEMPTY (generic/154 and generic/155 fail
  with patch 26 alone). If the server reports that the name is the
  file's last link, no file is open on it, and the client holds a
  write delegation, the client now discards the file's cached data
  instead, as a local filesystem does. It holds the delegation until
  the REMOVE is done, so that no other client can hard-link the file
  in between. rename() over such a file is handled the same way.

  Patches 14-15 add a helper that drops a file's cached writes without
  waiting for I/O in flight. Patches 16-17 let the client hold a write
  delegation across a REMOVE or RENAME, and give it back if the server
  answers NFS4ERR_DELAY. Patches 18-19 use them in unlink() and
  rename().

Write delegation returns and close-to-open consistency (20-25)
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

- Patch 20 counts the write requests of a file in two parts: those
  made before the last close() under a write delegation, and those
  made since, by a generation number that close() bumps. A request
  leaves the count once its data is on the server: written FILE_SYNC
  or committed, as close() without a delegation would leave it.
  struct nfs_page grows from 96 to 104 bytes on 64-bit.

- Patch 21 starts writeback when the state manager returns a write
  delegation and data written before the last close() isn't on the
  server yet. Data written since then, through a file that is still
  open, is owed nothing until that file is closed. It uses the
  nfs_flush_async() work item from patch 8, so the writeback is
  throttled and waits out congestion without holding a worker.

- Patch 22 adds nfs_flush_notify(), which starts that writeback and
  reports when the data written before the last close() is on the
  server. Nothing waits for it: WRITE and COMMIT completions queue the
  flush work item, which sends the rest of the writeback and then the
  COMMITs. The COMMITs never go out from the state manager, where
  LOCALIO would run them inline as an fsync() of the server's file.
  When another writer keeps the file under writeback, as on a
  write=eager mount, the COMMIT goes out once the commit list holds as
  many requests as are still owed from before the close().

- Patch 23 holds the return until that report. A close() and a return
  that race are ordered under the delegation's lock: either the return
  sees the data of the close(), or the close() sees the return and
  flushes, as it does without a delegation. While the return is
  pending, new opens on this client go to the server. The wait is
  bounded at two thirds of a lease period, so that the server does not
  revoke the delegation. On a nocto mount, the client starts the
  writeback but does not wait for it.

- Patch 24 makes that writeback ignore congestion when the server
  recalled the delegation, since another client is waiting for it.
  Its WRITEs are still counted, so other writers wait for them. LRU,
  watermark and CB_RECALL_ANY returns stay throttled, until a recall
  comes in while one is pending.

- Patch 25 adds tracepoints for deferred returns. One of them fires
  when a return goes ahead at the deadline, which can break CTO for
  that file.

The cost of these patches is latency on the client whose OPEN recalls
the delegation. Its OPEN gets NFS4ERR_DELAY until the data is written
back and committed, and because it retries after fixed intervals
(0.1s, 0.3s, 0.7s, 1.5s, ...), it usually waits longer than the
writeback itself. With knfsd, an OPEN that recalled a delegation over
1GB of unwritten data took 1.55s instead of 0.1s, and 1.5-5.6s while a
streaming writer ran on the first client. Stock answers that OPEN in
0.1s, but the data it then reads can be seconds out of date. With a
space_limit of 0, stock pays for this in close() instead (1.21s for a
1GB file); with the series and patch 26, the writer's close() returns
at once and the wait moves to the reader's OPEN. A nocto mount does
not wait for the writeback, so this does not apply there.

close() under a write delegation (26)
-------------------------------------
Today, close() of a file under a write delegation writes back,
COMMITs and waits whenever the outstanding requests exceed the
delegation's space_limit. knfsd sends a space_limit of 0, so with
knfsd a write delegation gives close() no benefit. Patch 26 makes
close() under any write delegation call nfs_flush_nowait(), as it
already does when the space_limit lets the client keep the data
cached. With patches 20-25, CTO still holds.

Results
-------
Client: 80 CPUs, 256GB RAM. Server: knfsd with 64 threads, exporting
XFS on NVMe. Link: 25GbE, 0.16ms RTT. NFSv4.2, wsize=1M. The default
nfs_congestion_kb on these hosts is 256MB. "stock" is the base kernel,
and "all" is the whole series. The two kernels were measured on the
same hosts within one day. Each number is the mean of 5 runs:

                                                 stock       all
  fio 4k random write [1]
    throughput                                476MB/s   477MB/s
    max WRITE data in flight                   39.8GB     256MB
    max data under writeback                   42.2GB     9.0GB
  write + fsync, 1 x 16GB                     812MB/s   817MB/s
  write + fsync, 4 x 4GB                      964MB/s   944MB/s

  Link shaped to 2Gbit. A 64GB streaming writer on one mount, and a
  64KiB create/write/fsync/close loop on a second mount of the same
  server:
    files/s                                       3.7        16
    OPEN p99                                    382ms     144ms
    fsync p99                                   326ms      86ms
    max data under writeback                     44GB    0.60GB
  With both on the same mount, files/s went from 3.6 to 16 and OPEN
  p99 from 341ms to 105ms.

  With a knfsd changed to grant a 1GB space_limit, so that close()
  under a write delegation only starts writeback:
    close() of a 1GB file                       3.3ms     1.0ms
    close() of a 4GB file                        13ms     1.1ms
    1GB file closed while a streaming writer
    runs: time until another client reads the
    new data                                     4.2s      3.2s
  (The stock time varied from 0.3s to 11.7s between runs, the time
  with the series from 2.6s to 3.9s.) The series is correct here, but
  not much faster. On stock, the other client opens the file in 0.1s,
  but reads stale data until that time, which breaks close-to-open
  consistency. This happens also with no other load: for a 1GB file,
  it read stale data for 0.37s. With the whole series, the first OPEN
  on the other client returns when the data has been written back and
  committed, and the client then reads the new data. This was true in
  all of the runs.

  Unmodified knfsd (space_limit of 0):
  1 thread, create/write/close
    64KiB files/s                               2,333     4,460
    1MiB files/s                                  588     1,129
    close() p50, 64KiB files                   0.22ms     3.8us
  close() of a 1GB file                         1.21s     1.0ms
  close() of a 4GB file                         4.92s     1.1ms
  4GB file, close() until writeback ends        4.91s     3.68s

  With the series before patches 20-25 (measured separately), under a
  write delegation:
    stat() of a file with 4GB not yet written back              4ms
    rm of 4 x 4GB files right after close()                  0.66s
    (about 7.5GB of their data was never sent to the server)

The costs of the whole series, largest first:

- When the server recalls a write delegation because another client
  opens the file, the OPEN on that client now waits until the data is
  written back and committed. The other client retries an OPEN that
  gets NFS4ERR_DELAY after 0.1s, 0.3s, 0.7s and 1.5s, so with no
  other load its OPEN took 0.31-0.39s for a 256MB file and 1.55s for
  a 1GB file, instead of 0.1s. While a streaming writer ran on the
  first client, the OPEN took 1.5-5.6s for a 256MB or 1GB file,
  instead of 0.1-1.1s. In an earlier version of the series, the
  return did not wait for the COMMIT, and these OPENs took 0.31s and
  0.72s with no other load. For comparison, close() of a 1GB file on
  stock with a space_limit of 0 takes 1.21s.

- Two 8GB streaming writers with fsync were 2-6% slower. In a
  separate set of 10 runs each, stock wrote 864MB/s on one mount and
  909MB/s on two mounts of the same server, and the whole series 848
  and 855MB/s. This is about one standard deviation. In this test,
  all 16GB of data fits under the dirty limit, and stock has up to
  16GB of WRITE data in flight. With 32GB for each writer, the series
  was not slower (1229 and 1263MB/s on stock, 1252 and 1282MB/s with
  the series).

- The writeback for a recall ignores the congestion limit. For a 1GB
  file, at most 870-890MB (mean of 5 runs) of WRITE data was in flight
  to the server instead of 256MB. These WRITEs are counted, so other
  writers to the server wait until the count is below the limit again.

- With a space_limit of 0, the OPEN p99 in the create/write/close loop
  of 1MiB files went from 0.42ms to 1.55ms. The probable cause is that
  the writeback which close() no longer waits for overlaps the next
  OPEN.

An earlier pair of runs measured stock against patches 1-8
only. These runs are not comparable with the numbers above, because
the CPU turbo setting and other system software on the hosts changed
between the two pairs. The costs of the congestion patches alone were
small:

- A single-threaded create/write/close loop of 64KiB files completed
  3-6% fewer files/s in different sets of runs. This is about one
  standard deviation, and the per-run ranges overlap. With 1MB files
  there was no difference. Patch 26 more than recovers this.

- With a knfsd changed to grant a 1GB space_limit and no other load,
  the time from close() until another client could read a 1GB file
  grew by ~20ms (0.37s to 0.39s).

[1] The fio job from commit 2f1f31042ef0 ("nfs: Block on write
    congestion").
[2] https://lore.kernel.org/r/20261207-localio-fallback-v1-1-134e5e028ca0@kernel.org
[3] https://lore.kernel.org/r/20261211212633.859216-1-tmenninger@everpuredata.com

Please consider this for v7.6!

---
Changes in v3:
- New patch 1 from Tim Menninger: count write congestion in pages, not
  folios [3]. The later patches rework the same code, so the code at
  the end of the series is unchanged
- Move the write congestion patches first; the delegated attribute
  fixes are now patches 9-12
- New patch 11: return NFS4ERR_DELAY when the wait for a referring call
  in CB_SEQUENCE times out, instead of processing the callback
- New patch 12: under a delegated mtime, send explicit timestamps to
  the server in the SETATTR (fixes generic/258 with
  OPEN_DELEGATE_WRITE_ATTRS_DELEG)
- Tracepoints: nfs_write_congestion_wait also reports the file, the
  sync mode and whether the writeback is background, kupdate or
  sync(2); new nfs_write_congestion_wait_done reports how long the wait
  took (Tim Menninger)
- On a write=eager mount, writeback that write() starts now also waits
  after its last WRITE. Before, a write() of up to wsize went out in
  that one WRITE, so an eager writer doing such writes was never
  throttled (Tim Menninger)
- New tracepoint nfs_write_congestion_skip, for each WRITE to a
  congested client that doesn't make the writer wait, with the reason
  (Tim Menninger)
- nfs_flush_notify(): send the COMMITs from the flush work item, never
  from the state manager or a COMMIT completion, where LOCALIO would
  run them inline as an fsync() of the server's file
- nfs_flush_notify(): when another writer keeps the file under
  writeback, as on a write=eager mount, send the COMMIT once the
  requests from before the close() can all be on the commit list.
  Before, the return waited until its deadline
- A recall of a delegation held over a REMOVE or RENAME now also
  switches a return that is already waiting for writeback over to
  unthrottled writeback
- Delegation returns waiting for writeback: a work item of a detached
  delegation no longer clears NFS_INO_WB_NOTIFY or
  NFS_INO_FLUSH_UNTHROTTLED under its replacement, and a reclaim or a
  new grant of a revoked delegation resets the return clock and
  NFS_DELEGATION_RECALLED
- Don't discard an unlinked file's data when the server doesn't report
  the link count, re-check the link count once the delegation is held,
  and don't trust it across a reclaim or a new grant of a revoked
  delegation
- Bound the congestion wait: on a soft mount, by the mount's own RPC
  timeout, so that a hard mount of the same server can't hang it; in
  integrity writeback, to a second at a time, so that small fsync()
  callers can't starve a large one
- Comment, documentation and tracepoint fixes
- Results re-measured on the final series. The return now also waits
  for the COMMIT, which makes an OPEN that recalls a delegation over
  1GB take 1.55s instead of 0.72s; this is now listed first among the
  costs
- Patch 22: drop Tim's Reviewed-by, since the COMMIT handling changed
- Link to v2: https://lore.kernel.org/r/20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org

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
Jeff Layton (25):
      NFS: add tracepoints for write congestion
      NFS: fall back to RPC when LOCALIO can't start an I/O
      NFS: move write congestion state to struct nfs_client
      NFS: charge write congestion at RPC submission, per target client
      NFS: throttle writeback in the writepages loop, for all sync modes
      NFS: document write congestion control and nfs_congestion_kb
      NFS: add nfs_flush_nowait()
      NFS: keep the attribute barrier when applying a CLONE reply
      NFS: refresh the delegation's change attribute on reclaim
      NFS: return NFS4ERR_DELAY when a referring call wait times out
      NFS: send explicit timestamps to the server under a delegated mtime
      NFS: don't block in getattr's flush under a delegated mtime
      NFS: add a nonblocking mode to nfs_lock_and_join_requests()
      NFS: add nfs_discard_folios()
      NFS: allow a write delegation to be held across a REMOVE or RENAME
      NFS: give a held delegation back when REMOVE or RENAME gets NFS4ERR_DELAY
      NFS: discard the data of an unlinked file instead of silly-renaming it
      NFS: discard the data of a file that rename() replaces
      NFS: count an inode's requests by close generation
      NFS: start writeback when a write delegation is returned
      NFS: add nfs_flush_notify()
      NFS: write back before returning a write delegation
      NFS: don't throttle the writeback that a recall waits for
      NFS: add tracepoints for delegation returns that wait for writeback
      NFS: ignore the write delegation space_limit on close()

Tim Menninger (1):
      NFS: count write congestion in pages, not folios

 Documentation/admin-guide/nfs/nfs-client.rst |  88 +++
 fs/nfs/callback_proc.c                       |  14 +-
 fs/nfs/client.c                              |   4 +-
 fs/nfs/delegation.c                          | 651 +++++++++++++++++-
 fs/nfs/delegation.h                          |  23 +-
 fs/nfs/dir.c                                 | 146 +++-
 fs/nfs/inode.c                               |  61 +-
 fs/nfs/internal.h                            |  37 +
 fs/nfs/localio.c                             |  27 +-
 fs/nfs/nfs42proc.c                           |   9 +-
 fs/nfs/nfs4_fs.h                             |   2 +-
 fs/nfs/nfs4file.c                            |  12 +-
 fs/nfs/nfs4proc.c                            |  34 +-
 fs/nfs/nfs4trace.h                           |  62 ++
 fs/nfs/nfs4xdr.c                             |  31 +-
 fs/nfs/nfstrace.h                            | 284 +++++++-
 fs/nfs/pagelist.c                            |  22 +-
 fs/nfs/write.c                               | 980 +++++++++++++++++++++++++--
 include/linux/nfs_fs.h                       |  22 +
 include/linux/nfs_fs_sb.h                    |  16 +-
 include/linux/nfs_page.h                     |   3 +
 include/linux/nfs_xdr.h                      |   7 +-
 22 files changed, 2342 insertions(+), 193 deletions(-)
---
base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
change-id: 20261204-nfs-write-congestion-9d4a8fabf4df

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


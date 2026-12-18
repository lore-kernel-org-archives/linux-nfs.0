Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612631;
	b=wuxSZ9/mcJR3jcNlw3PqDHIa5O0SafZPkJ37DHUuB34Anh2KMFAPEkAj5DJIlEt4XJff
	 1AbpE4K6zw9Tqw7BmS0kNwWAon77lZOkCTNrpgvBrZMGvVaiD73ZyoF6pbCnKFBG34Ujv
	 f+VKaPP5bre5qD6yC4wYGp3nf01t2TV/zJ0nLip4vpHTm4uLYgoyFAm+W6gZcdYpR2wm8
	 M80lRwlfyi+BcklzXDjvdB+RV3fqdz5YULpJNisyQ7pm0O6Q8tH3FWntn8yuF/lUp8udF
	 fapM01dTeFcmVBV+u+xQu6sT9N+5e04FJGU0VxjSqlfZ4KATjUCGUQPwgVJzwHuXcrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612631;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=C9Eoy4UPDw7RPjmYyUvkADrOqXpR5pUjH+t/nZmShzw=;
	b=IGnyd+v4Ssnw/ioAumq5gDNFgvsTQdo6XiAk4mCdnwoYOoCUOsUFIAIaxHo9H8j0/Jua
	 ZBDXPw5jUqkPEvL2+f8Unni1pT6FyWuoIdcfFWy10kpY6U9V8hWbebGwQYOggZE36wvMs
	 8G3mmgrYC6Su/mVexsn/FVl3nHInDTIoDJo1ZinMKwzbu8juL44G/TZpX4UrMu03Krf9M
	 TO1xFLuUPLrNXvC19P76I+nZgoniSDWlTc54eg6X7Tg75ztSnjyA6vfSD+nhfQHXhQrQc
	 NFAa4/7H0eyREg0nxHwTKY3i+xmsAUlB950x3wPYr3w8JLMDYGCmbSUlwQ2Fjddxi/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG11kD3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893AD606A695;
	Fri, 18 Dec 2026 16:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG11kD3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7901F000DB;
	Fri, 18 Dec 2026 16:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612631;
	bh=C9Eoy4UPDw7RPjmYyUvkADrOqXpR5pUjH+t/nZmShzw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bG11kD3UshVQCvKjVEHy4kgb6+c5+wlkxbyLRdG4QTs1L7RuM2216SnsohbuIy31U
	 K1cN07LbMG68e4HmDH0PRQEYFwkw1UVJalDqtelmZJeikWI1y5oz//KhM65qhEmigT
	 JNrEu9dkgHydD6x8shluYPtbhuvkvYuowcg544zzDeqVw1CH3+V456fdZcxbOIZddC
	 /NASP3/wJjrU/YfoaoUUW1fNTa4RCuEtmbYUhOoN7JgU1FIKyx1yYnaIGZh3Zr8XR+
	 saTHQRUtshyHCK7ZqiTpWAmBFfADPsthYMEiCg1ttP5/Oajszcl9wzfaqZ9IU5i3p0
	 kQ13zt21stbpg==
Message-ID: <538afa20c19f3e9508175aab753d4116e0dd690f.camel@kernel.org>
Subject: Re: [PATCH v3 00/26] NFS: rework write congestion control and
 delegation handling
From: Jeff Layton <jlayton@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, Gary Kim
 <gakim@janestreet.com>,  Jan Kara <jack@suse.cz>, Sagi Grimberg
 <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 	linux-doc@vger.kernel.org
Date: Fri, 18 Dec 2026 11:50:24 -0500
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 07:46 -0500, Jeff Layton wrote:
> This series has five parts. They are posted together because the later
> parts depend on the earlier ones, and because they touch the same code,
> but each part can be reviewed and merged on its own:
>=20
> - Patches 1-8: a rework of write congestion control. v1 of this
>   series had only this part, without patches 1 and 3. Patch 1 is Tim
>   Menninger's fix to count the pages of a large folio instead of one
>   per folio, which he posted on its own [3]. It comes first because it
>   should go to stable; patch 5 later replaces the code that it
>   changes. Patch 3 is a fix for an existing LOCALIO bug, which the
>   congestion rework makes worse. I posted it on its own before [2],
>   but the congestion rework depends on it, so it is now part of this
>   series.
> - Patches 9-12: fixes for delegated attributes. Patch 9 is a
>   prerequisite for patch 26: once close() no longer waits for
>   writeback, WRITEs can still be in flight after close() returns, and
>   the bug that it fixes becomes easy to hit. Patches 10-12 are
>   independent. All four can also go in on their own.
> - Patches 13-19: changes so that a delegated mtime and a held write
>   delegation don't make stat(), unlink() and rename() wait for
>   writeback.
> - Patches 20-25: the return of a write delegation waits until the
>   data written before the last close() is on the server, so that
>   close-to-open consistency holds. This fixes an existing bug with
>   servers whose space_limit lets the client cache the data. The cost
>   is a slower OPEN on a client that recalls the delegation: it now
>   waits for the writeback and the COMMIT (see Results).
> - Patch 26: close() under a write delegation no longer waits for
>   writeback, even when the server sends a space_limit of 0 (as knfsd
>   does). It comes last, so that close-to-open consistency holds at
>   every point in the series.
>=20
> Write congestion control (1-8)
> ------------------------------
> The NFS client limits the quantity of buffered writeback data that is
> in flight to a server. Currently this limit has three problems:
>=20
> - The client keeps the count in struct nfs_server, one for each
>   superblock. Each mount of the same server gets a full
>   nfs_congestion_kb budget. All pNFS data servers share one count with
>   the MDS. If one data server is slow, writers to the other data
>   servers also wait.
>=20
> - The count increases when a folio starts writeback, before the client
>   sends the WRITE. The count is in folios, but the limit is in pages
>   (patch 1 fixes this part).
>=20
> - nfs_writepages() checks for congestion one time, at entry, and only
>   for WB_SYNC_NONE. A writer that passes this check can then send an
>   unlimited quantity of data.
>=20
> Patch 3 fixes an existing LOCALIO bug: when LOCALIO cannot start an
> I/O, the request leaks, and its folios stay under writeback. With this
> series the leaked request would also keep its congestion charge, so
> LOCALIO now sends such a request over RPC instead.
>=20
> After this series, the client counts the bytes in a WRITE RPC when it
> sends the RPC. It charges the WRITE to the nfs_client that receives
> it. Thus, mounts of the same server share one limit, and each pNFS
> data server has its own limit.
>=20
> The writepages loop then checks for congestion after each folio, for
> all sync modes. If a WRITE went to a congested client, the writer
> sends its queued requests and then waits. This wait is safe only
> because the count includes only the WRITEs that the client sent
> (patch 5). Requests that the writer holds in its queue cannot keep the
> count high. The wait is bounded where the WRITEs that keep the client
> congested may not be the writer's own: on a soft mount, by the mount's
> own RPC timeout, so that a hard mount of a dead server can't hang it,
> and in integrity writeback, to a second at a time.
>=20
> Users can see two changes in behavior:
>=20
> - nfs_congestion_kb sets a limit for each server, not for each mount.
>   With pNFS, the total in flight can be the number of data servers
>   multiplied by the limit. The VM dirty limits continue to control the
>   total.
>=20
> - WB_SYNC_ALL writers (fsync, close, sync) also wait for congestion,
>   a second at a time. But close() under a write delegation should not
>   wait for congestion that other files cause. For this case, the new
>   nfs_flush_nowait() (patch 8) starts writeback, stops at congestion,
>   and queues the remaining data on a work item.
>=20
> Delegated attribute fixes (9-12)
> --------------------------------
> - Patch 9: the CLONE reply is applied with an attribute barrier when
>   the client holds a delegated mtime, so a GETATTR reply that the
>   server sent while the CLONE was in flight can't overwrite it.
> - Patch 10: refresh the delegation's change attribute when the
>   delegation is reclaimed.
> - Patch 11: when a CB_SEQUENCE names a referring call that is still in
>   flight after half a second, answer NFS4ERR_DELAY, as intended,
>   instead of processing the callback. Until now, a CB_GETATTR could be
>   answered with the attributes from before the referring call.
> - Patch 12: under a delegated mtime, send an explicit time from
>   utimensat() to the server in the SETATTR, instead of setting it only
>   in the client's inode. The server applies times that the client
>   reports under the delegation only when they move forward (RFC 9754,
>   section 5), so a time in the past, as from "touch -t", "cp -p" or
>   tar, was lost. This fixes generic/258 when the server grants
>   OPEN_DELEGATE_WRITE_ATTRS_DELEG. A CB_GETATTR reply that races with
>   the SETATTR can still report the old times; a server must not let
>   that reply undo the SETATTR.
>=20
> Patch 9 is a prerequisite for patch 26. With knfsd, close() under a
> write delegation now returns while WRITEs for the file can still be
> queued or in flight. Without patch 9, a CLONE can race with the WRITEs
> of the flush that close() started, and their replies could overwrite
> the attributes from the CLONE reply.
>=20
> stat(), unlink() and rename() under a write delegation (13-19)
> --------------------------------------------------------------
> - Patch 13: under a delegated mtime, the client keeps the timestamps
>   itself, so the flush in nfs_getattr() is only opportunistic. It now
>   uses nfs_flush_nowait(), and a stat() no longer waits for write
>   congestion.
>=20
> - Patches 14-19: after close() under a write delegation, WRITE and
>   COMMIT requests can still be queued or in flight, and they pin the
>   dentry. unlink() then silly-renames the file, and "rm -rf" of the
>   directory fails with ENOTEMPTY (generic/154 and generic/155 fail
>   with patch 26 alone). If the server reports that the name is the
>   file's last link, no file is open on it, and the client holds a
>   write delegation, the client now discards the file's cached data
>   instead, as a local filesystem does. It holds the delegation until
>   the REMOVE is done, so that no other client can hard-link the file
>   in between. rename() over such a file is handled the same way.
>=20
>   Patches 14-15 add a helper that drops a file's cached writes without
>   waiting for I/O in flight. Patches 16-17 let the client hold a write
>   delegation across a REMOVE or RENAME, and give it back if the server
>   answers NFS4ERR_DELAY. Patches 18-19 use them in unlink() and
>   rename().
>=20
> Write delegation returns and close-to-open consistency (20-25)
> --------------------------------------------------------------
> When the client returns a write delegation, it doesn't wait for
> writeback of the file's dirty data. A recalled delegation holds the
> other client's OPEN off with NFS4ERR_DELAY until DELEGRETURN, but the
> data written before the last close() may still be dirty or in flight
> at that point. After an LRU, watermark or CB_RECALL_ANY return, a
> later OPEN on another client isn't held off at all. Either way, that
> client can read stale data, which breaks close-to-open consistency
> (CTO). Today this happens with servers whose space_limit lets the
> client cache the data, because close() then only starts writeback.
>=20
> - Patch 20 counts the write requests of a file in two parts: those
>   made before the last close() under a write delegation, and those
>   made since, by a generation number that close() bumps. A request
>   leaves the count once its data is on the server: written FILE_SYNC
>   or committed, as close() without a delegation would leave it.
>   struct nfs_page grows from 96 to 104 bytes on 64-bit.
>=20
> - Patch 21 starts writeback when the state manager returns a write
>   delegation and data written before the last close() isn't on the
>   server yet. Data written since then, through a file that is still
>   open, is owed nothing until that file is closed. It uses the
>   nfs_flush_async() work item from patch 8, so the writeback is
>   throttled and waits out congestion without holding a worker.
>=20
> - Patch 22 adds nfs_flush_notify(), which starts that writeback and
>   reports when the data written before the last close() is on the
>   server. Nothing waits for it: WRITE and COMMIT completions queue the
>   flush work item, which sends the rest of the writeback and then the
>   COMMITs. The COMMITs never go out from the state manager, where
>   LOCALIO would run them inline as an fsync() of the server's file.
>   When another writer keeps the file under writeback, as on a
>   write=3Deager mount, the COMMIT goes out once the commit list holds as
>   many requests as are still owed from before the close().
>=20
> - Patch 23 holds the return until that report. A close() and a return
>   that race are ordered under the delegation's lock: either the return
>   sees the data of the close(), or the close() sees the return and
>   flushes, as it does without a delegation. While the return is
>   pending, new opens on this client go to the server. The wait is
>   bounded at two thirds of a lease period, so that the server does not
>   revoke the delegation. On a nocto mount, the client starts the
>   writeback but does not wait for it.
>=20
> - Patch 24 makes that writeback ignore congestion when the server
>   recalled the delegation, since another client is waiting for it.
>   Its WRITEs are still counted, so other writers wait for them. LRU,
>   watermark and CB_RECALL_ANY returns stay throttled, until a recall
>   comes in while one is pending.
>=20
> - Patch 25 adds tracepoints for deferred returns. One of them fires
>   when a return goes ahead at the deadline, which can break CTO for
>   that file.
>=20
> The cost of these patches is latency on the client whose OPEN recalls
> the delegation. Its OPEN gets NFS4ERR_DELAY until the data is written
> back and committed, and because it retries after fixed intervals
> (0.1s, 0.3s, 0.7s, 1.5s, ...), it usually waits longer than the
> writeback itself. With knfsd, an OPEN that recalled a delegation over
> 1GB of unwritten data took 1.55s instead of 0.1s, and 1.5-5.6s while a
> streaming writer ran on the first client. Stock answers that OPEN in
> 0.1s, but the data it then reads can be seconds out of date. With a
> space_limit of 0, stock pays for this in close() instead (1.21s for a
> 1GB file); with the series and patch 26, the writer's close() returns
> at once and the wait moves to the reader's OPEN. A nocto mount does
> not wait for the writeback, so this does not apply there.
>=20
> close() under a write delegation (26)
> -------------------------------------
> Today, close() of a file under a write delegation writes back,
> COMMITs and waits whenever the outstanding requests exceed the
> delegation's space_limit. knfsd sends a space_limit of 0, so with
> knfsd a write delegation gives close() no benefit. Patch 26 makes
> close() under any write delegation call nfs_flush_nowait(), as it
> already does when the space_limit lets the client keep the data
> cached. With patches 20-25, CTO still holds.
>=20
> Results
> -------
> Client: 80 CPUs, 256GB RAM. Server: knfsd with 64 threads, exporting
> XFS on NVMe. Link: 25GbE, 0.16ms RTT. NFSv4.2, wsize=3D1M. The default
> nfs_congestion_kb on these hosts is 256MB. "stock" is the base kernel,
> and "all" is the whole series. The two kernels were measured on the
> same hosts within one day. Each number is the mean of 5 runs:
>=20
>                                                  stock       all
>   fio 4k random write [1]
>     throughput                                476MB/s   477MB/s
>     max WRITE data in flight                   39.8GB     256MB
>     max data under writeback                   42.2GB     9.0GB
>   write + fsync, 1 x 16GB                     812MB/s   817MB/s
>   write + fsync, 4 x 4GB                      964MB/s   944MB/s
>=20
>   Link shaped to 2Gbit. A 64GB streaming writer on one mount, and a
>   64KiB create/write/fsync/close loop on a second mount of the same
>   server:
>     files/s                                       3.7        16
>     OPEN p99                                    382ms     144ms
>     fsync p99                                   326ms      86ms
>     max data under writeback                     44GB    0.60GB
>   With both on the same mount, files/s went from 3.6 to 16 and OPEN
>   p99 from 341ms to 105ms.
>=20
>   With a knfsd changed to grant a 1GB space_limit, so that close()
>   under a write delegation only starts writeback:
>     close() of a 1GB file                       3.3ms     1.0ms
>     close() of a 4GB file                        13ms     1.1ms
>     1GB file closed while a streaming writer
>     runs: time until another client reads the
>     new data                                     4.2s      3.2s
>   (The stock time varied from 0.3s to 11.7s between runs, the time
>   with the series from 2.6s to 3.9s.) The series is correct here, but
>   not much faster. On stock, the other client opens the file in 0.1s,
>   but reads stale data until that time, which breaks close-to-open
>   consistency. This happens also with no other load: for a 1GB file,
>   it read stale data for 0.37s. With the whole series, the first OPEN
>   on the other client returns when the data has been written back and
>   committed, and the client then reads the new data. This was true in
>   all of the runs.
>=20
>   Unmodified knfsd (space_limit of 0):
>   1 thread, create/write/close
>     64KiB files/s                               2,333     4,460
>     1MiB files/s                                  588     1,129
>     close() p50, 64KiB files                   0.22ms     3.8us
>   close() of a 1GB file                         1.21s     1.0ms
>   close() of a 4GB file                         4.92s     1.1ms
>   4GB file, close() until writeback ends        4.91s     3.68s
>=20
>   With the series before patches 20-25 (measured separately), under a
>   write delegation:
>     stat() of a file with 4GB not yet written back              4ms
>     rm of 4 x 4GB files right after close()                  0.66s
>     (about 7.5GB of their data was never sent to the server)
>=20
> The costs of the whole series, largest first:
>=20
> - When the server recalls a write delegation because another client
>   opens the file, the OPEN on that client now waits until the data is
>   written back and committed. The other client retries an OPEN that
>   gets NFS4ERR_DELAY after 0.1s, 0.3s, 0.7s and 1.5s, so with no
>   other load its OPEN took 0.31-0.39s for a 256MB file and 1.55s for
>   a 1GB file, instead of 0.1s. While a streaming writer ran on the
>   first client, the OPEN took 1.5-5.6s for a 256MB or 1GB file,
>   instead of 0.1-1.1s. In an earlier version of the series, the
>   return did not wait for the COMMIT, and these OPENs took 0.31s and
>   0.72s with no other load. For comparison, close() of a 1GB file on
>   stock with a space_limit of 0 takes 1.21s.
>=20
> - Two 8GB streaming writers with fsync were 2-6% slower. In a
>   separate set of 10 runs each, stock wrote 864MB/s on one mount and
>   909MB/s on two mounts of the same server, and the whole series 848
>   and 855MB/s. This is about one standard deviation. In this test,
>   all 16GB of data fits under the dirty limit, and stock has up to
>   16GB of WRITE data in flight. With 32GB for each writer, the series
>   was not slower (1229 and 1263MB/s on stock, 1252 and 1282MB/s with
>   the series).
>=20
> - The writeback for a recall ignores the congestion limit. For a 1GB
>   file, at most 870-890MB (mean of 5 runs) of WRITE data was in flight
>   to the server instead of 256MB. These WRITEs are counted, so other
>   writers to the server wait until the count is below the limit again.
>=20
> - With a space_limit of 0, the OPEN p99 in the create/write/close loop
>   of 1MiB files went from 0.42ms to 1.55ms. The probable cause is that
>   the writeback which close() no longer waits for overlaps the next
>   OPEN.
>=20
> An earlier pair of runs measured stock against patches 1-8
> only. These runs are not comparable with the numbers above, because
> the CPU turbo setting and other system software on the hosts changed
> between the two pairs. The costs of the congestion patches alone were
> small:
>=20
> - A single-threaded create/write/close loop of 64KiB files completed
>   3-6% fewer files/s in different sets of runs. This is about one
>   standard deviation, and the per-run ranges overlap. With 1MB files
>   there was no difference. Patch 26 more than recovers this.
>=20
> - With a knfsd changed to grant a 1GB space_limit and no other load,
>   the time from close() until another client could read a 1GB file
>   grew by ~20ms (0.37s to 0.39s).
>=20
> [1] The fio job from commit 2f1f31042ef0 ("nfs: Block on write
>     congestion").
> [2] https://lore.kernel.org/r/20261207-localio-fallback-v1-1-134e5e028ca0=
@kernel.org
> [3] https://lore.kernel.org/r/20261211212633.859216-1-tmenninger@everpure=
data.com
>=20
> Please consider this for v7.6!
>=20
> ---
> Changes in v3:
> - New patch 1 from Tim Menninger: count write congestion in pages, not
>   folios [3]. The later patches rework the same code, so the code at
>   the end of the series is unchanged
> - Move the write congestion patches first; the delegated attribute
>   fixes are now patches 9-12
> - New patch 11: return NFS4ERR_DELAY when the wait for a referring call
>   in CB_SEQUENCE times out, instead of processing the callback
> - New patch 12: under a delegated mtime, send explicit timestamps to
>   the server in the SETATTR (fixes generic/258 with
>   OPEN_DELEGATE_WRITE_ATTRS_DELEG)
> - Tracepoints: nfs_write_congestion_wait also reports the file, the
>   sync mode and whether the writeback is background, kupdate or
>   sync(2); new nfs_write_congestion_wait_done reports how long the wait
>   took (Tim Menninger)
> - On a write=3Deager mount, writeback that write() starts now also waits
>   after its last WRITE. Before, a write() of up to wsize went out in
>   that one WRITE, so an eager writer doing such writes was never
>   throttled (Tim Menninger)
> - New tracepoint nfs_write_congestion_skip, for each WRITE to a
>   congested client that doesn't make the writer wait, with the reason
>   (Tim Menninger)
> - nfs_flush_notify(): send the COMMITs from the flush work item, never
>   from the state manager or a COMMIT completion, where LOCALIO would
>   run them inline as an fsync() of the server's file
> - nfs_flush_notify(): when another writer keeps the file under
>   writeback, as on a write=3Deager mount, send the COMMIT once the
>   requests from before the close() can all be on the commit list.
>   Before, the return waited until its deadline
> - A recall of a delegation held over a REMOVE or RENAME now also
>   switches a return that is already waiting for writeback over to
>   unthrottled writeback
> - Delegation returns waiting for writeback: a work item of a detached
>   delegation no longer clears NFS_INO_WB_NOTIFY or
>   NFS_INO_FLUSH_UNTHROTTLED under its replacement, and a reclaim or a
>   new grant of a revoked delegation resets the return clock and
>   NFS_DELEGATION_RECALLED
> - Don't discard an unlinked file's data when the server doesn't report
>   the link count, re-check the link count once the delegation is held,
>   and don't trust it across a reclaim or a new grant of a revoked
>   delegation
> - Bound the congestion wait: on a soft mount, by the mount's own RPC
>   timeout, so that a hard mount of the same server can't hang it; in
>   integrity writeback, to a second at a time, so that small fsync()
>   callers can't starve a large one
> - Comment, documentation and tracepoint fixes
> - Results re-measured on the final series. The return now also waits
>   for the COMMIT, which makes an OPEN that recalls a delegation over
>   1GB take 1.55s instead of 0.72s; this is now listed first among the
>   costs
> - Patch 22: drop Tim's Reviewed-by, since the COMMIT handling changed
> - Link to v2: https://lore.kernel.org/r/20261211-nfs-write-congestion-v2-=
0-decc926ca54e@kernel.org
>=20
> Changes in v2:
> - New patches 1-2: delegated attribute fixes
> - New patches 10-16 and 23: stat(), unlink(), rename() and close()
>   under a write delegation (patch 23 was posted on its own before)
> - New patches 17-22: the return of a write delegation waits until the
>   data written before the last close() is on the server, so that
>   close-to-open consistency holds. Patch 23 now comes after them
> - New patch 4: LOCALIO sends an I/O over RPC when it cannot start it
>   locally, instead of leaking the request and its congestion charge.
>   It was posted on its own before [2]. Since then, as Ben Coddington
>   suggested, such a WRITE is sent FILE_SYNC, because a COMMIT through
>   LOCALIO would return a different write verifier
> - Tracepoints: remove a padding hole; also mark NFSv4.1 data servers
>   as DS
> - Keep the byte count in 64 bits, so that it cannot overflow on
>   32-bit
> - Background writeback also waits after its last WRITE, so writeback
>   of many small files cannot bypass the limit (but not if that WRITE
>   could not be sent)
> - Return WRITE submission errors from the throttle, do no more passes
>   after a fatal signal, and don't let a saved error hide the signal
> - nfs_flush_nowait(): use a dedicated unbound workqueue, drained at
>   module exit; use tagged writeback; no wait after the last WRITE.
>   Write back through filemap_flush(), so that the bdi bandwidth
>   estimate is kept. A work item that meets congestion waits on the
>   client's waitqueue and is queued again by the wakeup, so it does
>   not hold a worker
> - Docs: state what the count includes more precisely; add server
>   address and TLS to the client sharing rules; NFSv4.1 data servers
>   can share a client with the MDS; document that soft and hard mounts
>   of a server share one limit, and that NFSv4 trunking joins mounts
>   whatever their address, transport or TLS settings
> - Correct the overshoot bound in the patch 7 changelog
> - Rebase from v7.4-rc2 to v7.4-rc5, and re-measure the results on
>   the new base, with stock and the whole series run on the same day
> - Link to v1: https://lore.kernel.org/r/20261204-nfs-write-congestion-v1-=
0-f06cdcd58192@kernel.org
>=20
> ---
> Jeff Layton (25):
>       NFS: add tracepoints for write congestion
>       NFS: fall back to RPC when LOCALIO can't start an I/O
>       NFS: move write congestion state to struct nfs_client
>       NFS: charge write congestion at RPC submission, per target client
>       NFS: throttle writeback in the writepages loop, for all sync modes
>       NFS: document write congestion control and nfs_congestion_kb
>       NFS: add nfs_flush_nowait()
>       NFS: keep the attribute barrier when applying a CLONE reply
>       NFS: refresh the delegation's change attribute on reclaim
>       NFS: return NFS4ERR_DELAY when a referring call wait times out
>       NFS: send explicit timestamps to the server under a delegated mtime
>       NFS: don't block in getattr's flush under a delegated mtime
>       NFS: add a nonblocking mode to nfs_lock_and_join_requests()
>       NFS: add nfs_discard_folios()
>       NFS: allow a write delegation to be held across a REMOVE or RENAME
>       NFS: give a held delegation back when REMOVE or RENAME gets NFS4ERR=
_DELAY
>       NFS: discard the data of an unlinked file instead of silly-renaming=
 it
>       NFS: discard the data of a file that rename() replaces
>       NFS: count an inode's requests by close generation
>       NFS: start writeback when a write delegation is returned
>       NFS: add nfs_flush_notify()
>       NFS: write back before returning a write delegation
>       NFS: don't throttle the writeback that a recall waits for
>       NFS: add tracepoints for delegation returns that wait for writeback
>       NFS: ignore the write delegation space_limit on close()
>=20
> Tim Menninger (1):
>       NFS: count write congestion in pages, not folios
>=20
>  Documentation/admin-guide/nfs/nfs-client.rst |  88 +++
>  fs/nfs/callback_proc.c                       |  14 +-
>  fs/nfs/client.c                              |   4 +-
>  fs/nfs/delegation.c                          | 651 +++++++++++++++++-
>  fs/nfs/delegation.h                          |  23 +-
>  fs/nfs/dir.c                                 | 146 +++-
>  fs/nfs/inode.c                               |  61 +-
>  fs/nfs/internal.h                            |  37 +
>  fs/nfs/localio.c                             |  27 +-
>  fs/nfs/nfs42proc.c                           |   9 +-
>  fs/nfs/nfs4_fs.h                             |   2 +-
>  fs/nfs/nfs4file.c                            |  12 +-
>  fs/nfs/nfs4proc.c                            |  34 +-
>  fs/nfs/nfs4trace.h                           |  62 ++
>  fs/nfs/nfs4xdr.c                             |  31 +-
>  fs/nfs/nfstrace.h                            | 284 +++++++-
>  fs/nfs/pagelist.c                            |  22 +-
>  fs/nfs/write.c                               | 980 +++++++++++++++++++++=
++++--
>  include/linux/nfs_fs.h                       |  22 +
>  include/linux/nfs_fs_sb.h                    |  16 +-
>  include/linux/nfs_page.h                     |   3 +
>  include/linux/nfs_xdr.h                      |   7 +-
>  22 files changed, 2342 insertions(+), 193 deletions(-)
> ---
> base-commit: 3e19991734326332c736e24c9b47b2cffb8f9e42
> change-id: 20261204-nfs-write-congestion-9d4a8fabf4df
>=20
> Best regards,

Ouch! Sashiko chewed this version up and spit it out. I think I might
start with a simpler (and smaller) set of changes that may not be as
full-featured. I'll send a v4.
--=20
Jeff Layton <jlayton@kernel.org>

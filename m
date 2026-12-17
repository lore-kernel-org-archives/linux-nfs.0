Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514937;
	b=ogQhz8mpBST1RIVHKiDfgRiEkkXEHY7iX437gm5pcr5kACP6pruhSH0dPGKTtiNIbBj4
	 9XnAbOCXjzWePMjBaXU4nJsihRBlxxQbcvNyExVTUEN5D6hJrfSmh9ERQg/ByJMOgsSGU
	 seUUBGP4QdMsnJwdDUIsnC2J0zEbwShWA3D7m1oH1WoVcezZ7GSaodMLXc/Eavf2dHYDF
	 Qk4k4YIGa2Q986ZaDKCDFx6lRYCycA5Y0pYZMBG8iQP0VLz3z6kLMv8yqIIxu3UvYdEI0
	 jrU5X1vgFv5ZXPW1iWJXrbKPIfFfLuVNrtVbG7OkMlI+pP16aeN8SbZ3YnmCZMMW8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514937;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WxioQygESX0I+qf09aPG5VF1fRxSC3tsjGfAHXtQfrs=;
	b=HFa53f/EkcCeYZnUBlX1vkCK32Jvc+3SRnDsceb+kgYGJmITEs9U5F+q8dj8Bqs83upP
	 jGalbmDVY3SYF9meEgSVghIeF1h9aANr85LbuN58rjPh+R+W11LRnyFYCWmE7q2e1tnaF
	 /ib19YKxJ6Foh7Y+Mi2QSyIhXCqkQ6QsklY8AHIPfBavwEvdP+ruxklhuNvITF71dPOrM
	 7WgzZLB5PGd0ihhHR2KuSkNovvra3VoAA0Id7dNKVFAd1GR/aBX1RLWxcEVhW+g0smZUH
	 whhfEXxW/WMgHAmkt2ptySuXKUGVREpSDZTuQFdRQg4GORtS7ZeqjyiY93L2A/oAbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMzzhybO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A57606A33D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 13:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMzzhybO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8D71F00936;
	Thu, 17 Dec 2026 13:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514936;
	bh=WxioQygESX0I+qf09aPG5VF1fRxSC3tsjGfAHXtQfrs=;
	h=From:Subject:Date:To:Cc;
	b=mMzzhybOtw788dOyKinAULbTHH8GUS/2T9WsveVk8foNsHqhX4sv8jgUqDg4OEUxA
	 A7iJiiwl2r2E7WmDMhXNEelIpL/jMiPwa7ljtAojoGwtLPZSDHQDsm9v7bk6jDvjyc
	 AFtUl8IRZRorpuIaaLWEVXcGYCGmepEc/8F3qET455NRSS2wCyrOzwseFDL+pP/9lB
	 G4VvXDwdJtrz399i2GVhw6ldXPrrSCe15JpS/4wHWhE7CT9pGaYZS8iYCkrTNAH5Xo
	 UPjoa4ACLkMtH385WWfdvuV16/p3TrDm6u/YwAz4MnxCnEDgC6u/MqnfyNMklSd/EE
	 GJ2pF3sgSjsKA==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v6 0/5] LOCALIO: don't recall a localio client's own
 delegations
Date: Thu, 17 Dec 2026 08:41:56 -0500
Message-Id: <20261217-localio-deleg-v6-0-9369b83d24eb@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XPzWqEMBiF4VsJ39qv5NcwrnofZRaanDihYkosM
 mXw3svMyirdHnheOA9aUDMW6sSDKta85DJTJ9pGULj18wjOkTpBWupWaWl5KqGfcuGICSNH6aO
 FBy7GUyPoqyLl+6v3cW0E3fLyXerPK7+q5/pfaVUs+RLD4KO2sNq9f6LOmN5KHemZWvWe+yPXL
 NlohGQApKRO3Oy4kkduWDJcMjY5Y5QcTtzuuTpyy5LbHgheO+dUe+Juz0/fHUtWQachKIcQ4x+
 +bdsv15pjfqcBAAA=
X-Change-ID: 20261204-localio-deleg-d07d4e7ee937
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5817; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=pjJIKLdDzmDDFvJKkhMePMtwNOT7AdsbQGoopiC4qXw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+awv0XBVTG2UC8OWYU5lYyv4WuriScyqArr8
 gp8pqg8ly6JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPmsAAKCRAADmhBGVaC
 FSEuEACdPwnqGB8BNWJYUCq9oWvsus9IpEg2wa9JFWVmQNJd+ITbb0zDdNjxzpLN+c2dDnzsDK7
 1CYG+4sRx5Ka9kl/cYUAbs/hepnG32dlsuTNnhJU7UwNACKuwePOC/7kLfDBdlorgQpPnWhk3lv
 SzTcGYrRryOmBsC17jgvPpR3A96Yha3IYYR0PnTwg0AiURMVQieUVS8PABAwxCXY3xkk8A0PWAx
 jRWLQJku6F4qrsQBZYxx/HHLEuk0/ouHZMlh+mxIg+VPFfJQFlhWFYnsn580sZZCleKlhXwAnLa
 FP0/jBMzTGB3HH79oRznkQOJtcoZtpp/0lwViy1Sma8zyscxYszlHeqHS1zWZbX94T/acUkYNxZ
 k3cQGRgNAhZ/uRpWsOJLJc1kFtLAV8eZPEkJ4WyDkn4+xXABJO7ygQDCb3ZVZJ9YMRDT6WKDKFA
 msUoe04CLoVN0CCUmdz9lems0imBOQ16uEtZuOVJukiUiBamtqtfBM4M253w+RZ89DEYraWhRwX
 4d9lJMuP5OzNHjl09w+hVUTmnQKVEhIgXvAlhfKF+xuEDTtQe++GoD5Fh2zcwhCSIY5+NaipVYD
 ZXD+C8bNPiozpRNxNYRI6SVSa0dpW1gnv1olNyWLuuAzkv8Zqtb0WFfDZ7kxNbnJavFkycMLJXy
 1uixGypsNrQM9Uw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This patchset fixes an issue with localio: namely that localio opens
break the client's own lease. Because that open is done from the
client's context, we can't rely on looking at whether it's an nfsd
thread.

Thus we need to do a bit of extra tracking in the server to keep track
of tasks in localio. The first patch adds this. The second patch marks
a WRITE_ATTRS_DELEG delegation written when its holder writes to the
file through localio, since those writes bypass nfsd4_write(). The last
three patches make the localio callers in the client pass in the right
info to vet the lease holder and breaker.

This series is based on the bugfix series that I just posted [1], which
now carries the patch that orders the dl_written test after clearing
FMODE_NOCMTIME (the first patch in v4 and v5). The second patch here
needs the nfsd4_deleg_file_written() that it adds.

This is a combined client and server patchset, but most of the changes
are in nfsd, so this should probably go in via Chuck's tree.

Please consider for v7.6!

[1]: https://lore.kernel.org/linux-nfs/20261217-delegts-wt-v2-0-6806816116be@kernel.org/

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Changes in v6:
- nfsd: move the patch that orders the dl_written test after clearing
  FMODE_NOCMTIME to the delegated timestamp series, and rebase onto it.
  In that patch, add an smp_rmb() before nfsd4_deleg_file_written()
  looks up the lock context, so it can't miss a context added by the
  grant whose FMODE_NOCMTIME the caller saw
- nfs: put marked_written in a hole in struct nfs_local_kiocb, so the
  struct stays at 256 bytes
- Link to v5: https://lore.kernel.org/r/20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org

Changes in v5:
- nfsd: in nfsd4_write(), mark the delegation through its lease with a
  new nfsd4_deleg_file_written(), since unhashing takes it off
  fi_delegations before it is finalized, and test FMODE_NOCMTIME again
  after the write in case a delegation was granted while it ran
- nfsd: don't store dl_written when it's already set
- nfs/nfsd: LOCALIO writes use nfsd4_deleg_file_written() too, and
  nfs_local_write_done() tests FMODE_NOCMTIME again after the write
- nfs/nfsd: new patch: name the client on LOCALIO writes too, via a new
  nfsd_file_write_iter op, since file_remove_privs() can break the
  client's own delegation and fail the write with -EAGAIN
- nfs: move nfs_local_clientid() into the new write patch, which needs
  it first
- flexfiles: note in the changelog that the client ID is also dropped
  after nfsd invalidates the metadata server client's LOCALIO
  registration, until it is probed again
- Link to v4: https://lore.kernel.org/r/20261211-localio-deleg-v4-0-6aeec7255516@kernel.org

Changes in v4:
- nfsd: new first patch: order the dl_written test after clearing
  FMODE_NOCMTIME, which nfsd4_write() needs as well
- nfsd: drop ntli_localio, and record LOCALIO opens done by nfsd threads
  in the per-task hash too, since rq_private isn't valid for the whole
  life of an nfsd thread
- nfs/nfsd: new patch: mark a WRITE_ATTRS_DELEG delegation written when
  a LOCALIO write is done, via a new nfsd_file_mark_written op, instead
  of when a LOCALIO open spares it (that missed writes through a cached
  file, and marked the delegation on reads through an O_RDWR file)
- flexfiles: note in the changelog that sparing needs an AUTH_UNIX
  metadata server client
- Link to v3: https://lore.kernel.org/r/20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org

Changes in v3:
- nfsd: record LOCALIO opens with a client ID of 0 too, and make the
  hash global instead of per-net, so an open nested in another one by
  reclaim doesn't spare the outer open's client
- nfsd: mark a WRITE_ATTRS_DELEG delegation written when a LOCALIO open
  for writing spares it, since LOCALIO writes bypass nfsd4_write()
- nfsd: no unlocked hlist_bl_unhashed() in nfsd4_localio_breaker_end()
- nfsd: retitle the first patch, which spares nothing on its own, and
  drop its Fixes: tag (the NFS client patches carry them)
- Link to v2: https://lore.kernel.org/r/20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org

Changes in v2:
- nfsd: track LOCALIO opens in a per-net hash keyed by task, with
  per-bucket locks, instead of one list under a spinlock
- nfsd: give the hash its own cachelines at the end of struct nfsd_net
- nfsd: LOCALIO opens done by nfsd threads (re-exporting a local NFS
  mount) override the request's client, even when no client ID is passed
- Link to v1: https://lore.kernel.org/r/20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org

---
Jeff Layton (5):
      NFSD: let a LOCALIO open name the client whose delegations it spares
      NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation written by LOCALIO writes
      NFS/NFSD: tell nfsd which client a LOCALIO write is for
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c |  10 ++-
 fs/nfs/internal.h                      |   7 +-
 fs/nfs/localio.c                       |  71 ++++++++++++++---
 fs/nfs/pagelist.c                      |   2 +-
 fs/nfs/write.c                         |   3 +-
 fs/nfs_common/nfslocalio.c             |  13 ++-
 fs/nfsd/localio.c                      |  64 ++++++++++++++-
 fs/nfsd/nfs4state.c                    | 139 +++++++++++++++++++++++++++++++++
 fs/nfsd/state.h                        |  27 +++++++
 include/linux/nfslocalio.h             |  11 ++-
 10 files changed, 326 insertions(+), 21 deletions(-)
---
base-commit: caa56f04284e6c3600410c8748be180fb18b923f
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


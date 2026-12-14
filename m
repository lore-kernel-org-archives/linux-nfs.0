Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260402;
	b=hsZhl7m04LGysmdCp8cBFpWAmQtctBwWiFgZGUrOyNCdvlBZXTct6nkjrbjr1rbYEUfM
	 f9BBJraMQoMncCxd6AU4HPJ8ZJlRGB9geuHBk2GheJEE5WLMRj8eadqtYnsrMaKk0q8jX
	 cTk1llQP9AAzMVTi/QGDHPx0VS//vH65I+0Mivr/bgqLBc/nQRE9IMQAV0jr/mnZ7p0HA
	 RNm/UBWfjxTTuZAU3hgCmujgX9E3dbypHGgItrkjH4Muxfbq3Qirk0NqE/2L8xrYU9gNu
	 YW0A8a+LaMWts0Bi55nqOSepPLYT8aFO2jZh2XT3oNR1zESxwAQ7cvc62dp4SNEyUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260402;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0/iHZtrwNRf1y+1rcvsC/aT2lqEDGWRGg2WQT8i4cDY=;
	b=q/WBZQfl5GB3d57PKHNCvOSZHM/Dt1oPtbHZFbTgvVEZEdrUyuyM0Rzg/keDQXxRaGst
	 nGCtk+3tfIJ7Izp6y9AO7JTMncMqajvYrg6vTfPW0jVqkWxm19BlvXLHfaJnk/Kj/tORX
	 iOgOgopU7qXeg4pB+IbUYI2JO6UdiMV8KQ7IYogj2+UPzrupQR3PURdJXLVuYLjilt4Bp
	 pQIP97uuH74pb747vDv4uoamnK8FpFOVQYjmIDWMHDvJyUK4T2Ekt/EC8Ibwe65gIQ226
	 iADHIZCzl0jYfR6Jc/Z03DFwen34yZFWQ2r7GsXy9dctaj9x8InYbuXJfF27D8Nf3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l83Pyamf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E394606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l83Pyamf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49CF1F01563;
	Mon, 14 Dec 2026 14:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260401;
	bh=0/iHZtrwNRf1y+1rcvsC/aT2lqEDGWRGg2WQT8i4cDY=;
	h=From:Subject:Date:To:Cc;
	b=l83PyamfzLixoYBVs8CUD/Wgb0/WKBym7d7pHuqUpw5dZrc0BKqOZisE2L1Kk9uvX
	 QRt3LzKxa6rCFNS/BVjO06EWq5ce0wSHQqtQl6G7C35J/1HkpR9yG91RDosxXpGgXE
	 2/4e9JPcKT0BNM9Pvq6IdCEA4b/evuIyNBuPWi7KY4Ui6/aFFlO9lI67hq7vrx4gLb
	 AG69PpaaDJWqwU0/+Oy4aejmG6rOolFeT/Y/YJNWJgCi6QiiDrYQ9dBoDWrFSkytNp
	 5QCeZSPbJIat/ZhT++9S0h71XVywCUkBImdOZAKhYN0DAlDYWiTzER3IsccjJ+iopf
	 wPNnje4HZOAxQ==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v5 0/6] LOCALIO: don't recall a localio client's own
 delegations
Date: Mon, 14 Dec 2026 09:59:36 -0500
Message-Id: <20261214-localio-deleg-v5-0-1c2fbc15ecdd@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMzYrCMBSG4VsJZ90z5LfBruY+xEVNvtRgaYZUi
 oP03gdddSpuX3jeB82oGTN14kEVS55zmagTrhEULv00gHOkTpCWulVaWh5L6MdcOGLEwFH6aOG
 Bg/HUCPqpSPn++h1PjaBLnm+l/r72i3rWT6dFseRDDGcftYXV7vuKOmH8KnWg52rRW+73XLNko
 xGSAZCSeuNmw5Xcc8OS4ZKxyRmj5PmN2y1Xe25ZctsDwWvnnGr/8XVd/wCSsB8taAEAAA==
X-Change-ID: 20261204-localio-deleg-d07d4e7ee937
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4948; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=pqpYI9onWdG3b9BzMqkBmzJZj4O7h9z7Fg+H3abIXFA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIARnt6moSgvRjxMb/0HkXoj3yRZ5jlDmFV24c
 kGnzuF4iXqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayAEZwAKCRAADmhBGVaC
 FTK8D/47mW6icTv2lt+al4J6a48sHWPAg0ewCzbsq4X/4f1Gp7InfDFePr3/wGYnLIrSn96p1mH
 wVJquWWiEZmDvorGRHAFMV8734TeGjaq+TvPDiWgoVNnWacBE/hSGleaj+iD6+/i4kcLX7u1W64
 B80hmeshCrp0I/7cT+JVJdxsdh7rsN35aeGdWz3Vge7hcSuVxiSbkOIjsh4oMsYqjaQsTGKQLdl
 LpnSphpJvtB9RAMe7uBI4ov0DmRN/Jx1w7UabzM3eDGVdRAN63TJiGUftiMOP3uLVuBt6fZxojB
 dIpDojXHeWfDFoD8hTyV3/kZ0/S5x9n6rN+cCfljpNWN5ImDnDnyB/woMcPokpIzwYMZjJq8x4M
 F0CY6TKUKF/Welk0eBKybWXo8yfCBRKTGmbPSjogYagyIeN1LLCM5i2Z5h+ehgZIoH9wW5jKYtR
 sb49GIn1Kzqa0jqfap7Rd+pRrTyaXA9jp83HHccaayoZrI/elnj6AB1+Jj5wlUX4Z7NkqmlGvIY
 xINUOj5UVzPHJblyAik+AepOJKY5rGriWzQZ0+lt+EHje735+ZbnljYwjt7XrO/NMU6XQYzrEF4
 w4r3KA5p3GhA2vbhJdKueEI8LYyesLA6iCxk+Qne+JRzjZsqx6mMK7+BjhApPdj1o2nWC7XOSgV
 P7rANjeLspWEt5w==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

v4 just fixes up some more issues that Chuck and Sashiko pointed out.

This patchset fixes an issue with localio: namely that localio opens
break the client's own lease. Because that open is done from the
client's context, we can't rely on looking at whether it's an nfsd
thread.

Thus we need to do a bit of extra tracking in the server to keep track
of tasks in localio. The first patch adds this. The second and third
patches make the localio callers in the client pass in the right info to
vet the lease holder and breaker.

This is a combined client and server patchset, but most of the changes
are in nfsd, so this should probably go in via Chuck's tree.

Please consider for v7.6!

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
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
Jeff Layton (6):
      NFSD: order the dl_written test after clearing FMODE_NOCMTIME
      NFSD: let a LOCALIO open name the client whose delegations it spares
      NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation written by LOCALIO writes
      NFS/NFSD: tell nfsd which client a LOCALIO write is for
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c |  10 +-
 fs/nfs/internal.h                      |   7 +-
 fs/nfs/localio.c                       |  70 ++++++++++--
 fs/nfs/pagelist.c                      |   2 +-
 fs/nfs/write.c                         |   3 +-
 fs/nfs_common/nfslocalio.c             |  13 ++-
 fs/nfsd/localio.c                      |  64 ++++++++++-
 fs/nfsd/nfs4proc.c                     |  16 +--
 fs/nfsd/nfs4state.c                    | 200 ++++++++++++++++++++++++++++++++-
 fs/nfsd/state.h                        |  31 +++++
 include/linux/nfslocalio.h             |  11 +-
 11 files changed, 398 insertions(+), 29 deletions(-)
---
base-commit: da690fd5a3355094a20e385ed08a294906277ffc
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


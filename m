Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991532;
	b=MjgYKW5cZyFRRQywvCRFsGu9MeOtKojoL5Ex2xcZvuj+GvhVsrM53RM8YiCHR1Nw/UIh
	 +DGV1kWRT2ZY4/nqR9hZhCSbFvV6BYTCyQjdVnUtbBHT6hYbNjEBTouMEe1xIEpX1NfxZ
	 oIh91G9xaU9CeJKHvmzO4Z0os4MN1z26qnK9pqIjoEM/TonkkL/6tAuSROL6Y2FHpuh2J
	 Evm1r6l1hYSqPvD7RezCkdBbkY5dMg0Y7EPk1IaH2tfWGw/mJAY3qkVNsMAJOVQx2y2ia
	 BVAX3sPL/CTbTpuNCbYl94PITtZ4SenEdS3UYzZp6xEV0+Tn5CK1cMy94kJVfDN6uaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991532;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XKaNQKX740xL7E2PbE+YPa66ODDAb0B5TBjhEh3LSG8=;
	b=N1JjdO2FX0b+saihNMy5AHVtGYamyXR9WRLPnzXtuMaGTLMxvV7Q/KSllDO7LxRVRrxO
	 DwMbyOBUzlKVeuLZYI7N9oShq7GtW1cN8SrJtKS+6oxEzDEpqt8BLGz1s0LdT6g7cgVOz
	 vYnJ0P4JhzBPPV5UfbNump0U8LL5ANL8ZA8PTST8sCp101B7fOdIOf2CWrvHLAtmIXAG+
	 KGE54k+zLS+hZs80iwmVadu7MgSedQaaPhG/VfK1wS9VjvzuJGqK3aqh0eF75zyBEstrX
	 6M0Ni98VQaJOswkfYdgXbLL8ZJfO/oRxTTBz1yfkibkUUmkeJsVaCnGsZriJzY8g0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by7jn9GQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E923C606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by7jn9GQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94AF71F0093B;
	Fri, 11 Dec 2026 12:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991531;
	bh=XKaNQKX740xL7E2PbE+YPa66ODDAb0B5TBjhEh3LSG8=;
	h=From:Subject:Date:To:Cc;
	b=by7jn9GQifX/SlFmf3uZJ2ywqGPPY5YVvtHVoK/QAw/i7t13pKqeovFarZOsGvFtb
	 v78DRBv7xvNx1Zbj0bzCq0WYn/R1blqIPFzsTTd5JeuUm+CFL9BjjNbH+ABGYyftq6
	 phZOKR7Y0wnLG3u7PPp05bqdLbma0bFq1pO9N8NC13HRK/xuI6ezNyph4S79MvHOhX
	 JZ1ZsWI6iY6LCJymlq0/US2E7m2ukUJlpLWOj7LKh2L6pdueqHIBeBVfX+t4zyEFqx
	 bWwDpLChyoar1vHQ2+N9eSWa707ScPLD/wK5a7k50ot4fK5e0McEOTexPt0Py49Bz0
	 nLBMnfwADE+yw==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v4 0/5] LOCALIO: don't recall a localio client's own
 delegations
Date: Fri, 11 Dec 2026 07:18:37 -0500
Message-Id: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMSw6CMBRG4a00d8w1fWEDI/dhHAD9C42EmmKIh
 rB3oyMfcXqS76w0I0fMVIuVMpY4xzRRLWwhqBuaqQdHT7UgLfVeaWl5TF0zxsQeI3r20nkLB1T
 GUSHokhHi7fU7ngpBQ5yvKd9f+0U967/Tolhy5bvWeW1hdXk4I08Ydyn39Fwt+p27b65ZstHog
 gEQgvrh5o0r+c0NS0YZjA2lMUq2H3zbtgcUR4bsKQEAAA==
X-Change-ID: 20261204-localio-deleg-d07d4e7ee937
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3841; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=e1S9q0O9lU5tnLWckc/tsj7ht9cw+LhKwb4efFfJ3zs=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrG+okJ/NRiPOwyQoRj2MH8TPjm09uiatOCv9nM
 KO5wrncpUGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxvqJAAKCRAADmhBGVaC
 FenfEACpH+ug1r5El/tU+WSIcjNfCj++3HSGr5ecdjhStQlmfEZx6n+UrpBOFbjcfhm3rapA4zu
 l5NSjalRjdyd5OLYkbMhLXWio9Rx6jvuSEbBPYCTcACq3wTnWT6pD4THTS2bUwIKGvY/oL8i2YR
 3cz2xtcmW3qcoLBKQT0F9BAHdAY2ggBlI+YA6x3nYSbhXOg6tju/2uWEbNzvOxMy4OHMDjyLKRM
 xUwzMzhWWY7S/m3rEtsZzpNYHoJ3pYuoBdb9JUZZyB6ps3fkM8gwfDMoZu4QLvOqxnsy9Cnh1RG
 6hVQ9cMBiteHG4y80OZG64uKxDj97kmm7h6quwDz07ZSfcc1B9BWu+5n82rj1HnN0ZlfaN3kHlV
 6Fy59eqwtg9x1Oe6basSFA0Ixu/vmlTlIReM4KbhL3We9dvhms0T/+xuBaJCd8l0GZFa4OmIjwn
 N2RMyKcEirzCaJVTV3dx8siKkMnY9ovYioi9g4YS/tLvrCAEhsGPSQEHkuMx1h5c8vf4yuxGiDn
 pBhqjxfhPumAdzBjUeQOZUJoillBYBCe+VArkPYYhYAWIgt+hDyhbJGnNYb0JSis3RHA7w08aTL
 X5czjA0j1ZJTSFlK0GCWupKFlXGxjkiGcKYqitPy/OBBLf0F56Vwr/4LWSlwrq2IhlJhavX9rK6
 v/5VTmXN5VVr46g==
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
      NFSD: order the dl_written test after clearing FMODE_NOCMTIME
      NFSD: let a LOCALIO open name the client whose delegations it spares
      NFS/NFSD: mark a WRITE_ATTRS_DELEG delegation written by LOCALIO writes
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c |  10 +-
 fs/nfs/internal.h                      |   7 +-
 fs/nfs/localio.c                       |  47 +++++++--
 fs/nfs/pagelist.c                      |   2 +-
 fs/nfs/write.c                         |   3 +-
 fs/nfs_common/nfslocalio.c             |  13 ++-
 fs/nfsd/localio.c                      |  25 ++++-
 fs/nfsd/nfs4proc.c                     |  11 +-
 fs/nfsd/nfs4state.c                    | 184 ++++++++++++++++++++++++++++++++-
 fs/nfsd/state.h                        |  31 ++++++
 include/linux/nfslocalio.h             |   8 +-
 11 files changed, 318 insertions(+), 23 deletions(-)
---
base-commit: da690fd5a3355094a20e385ed08a294906277ffc
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829667;
	b=wOlXrw87Oa/nm1+PZz3a17VFkKzrDn0NqUy0nWT1dec7iMS75CKur1010y2FP87l1uBi
	 xQKqXP2Xewi9ig2kPf2BpXv1V8mVG4ni+Yl76zPYPCe/MkY2Lc18lYxWhNmkJ3Zi9Iiok
	 kY4SwA+2qlyQIxcgDHp3dyscQ5cFwqGdeS6T04JEhvwWY4Wmn3xCPEvKuJHW2FOrjLF5T
	 XVMt/16UNB7pjnrKBvnpZ87Ey2dmDAcBlow5JUtW6gU89tvlbQ3jMPIRHz3u/JxW2VefI
	 uv1mWX/f5D7aSQUeb+LhUlInecMCHAIdYLaZ9zfsbaXkh/I4Mrs9aTaashKS3CisxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829667;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yfZtyB+FXkOuv33Gq9pigEBok+sdT2o+eybUWi4Vi7k=;
	b=olXdJuzPOpIGER57l5F8bXGkMOS4CkP/tmqhm51UWhL1vAY0dlfvzCV7Td7YxGr4ydul
	 +iniBLHQpax2i38FeW2VYb5fKcdEKNjzOzNmcxZpGotlRUyeKfqtqBw20R1vPwSGWJWKL
	 sbPvVmGVx2ivFy23ookstg7ZogYAz31S8jXS0X3gLMKQnEueAdR9KDzkymanQlpOYD3+k
	 P2vt/CFXU1v+VOJs8Wrx1iCyRO8//Rwvw+dBH8TBDZ5mQtLMAnoqGCS0mbxbRRBUqZeRi
	 2OQUCPXd5bMysFWNb/UFlXiucgbEsWCFuS0ICKSeuX+lRf8g/Tu2zWneFvrVmihjxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Vd4QPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE14606A339
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 15:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Vd4QPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6666E1F00A04;
	Wed,  9 Dec 2026 15:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829667;
	bh=yfZtyB+FXkOuv33Gq9pigEBok+sdT2o+eybUWi4Vi7k=;
	h=From:Subject:Date:To:Cc;
	b=B7Vd4QPKT8e0uRCRFYjgXvIa6xWZ7RmyMecmYOrfLhrSAk46srUgQhWeOBcGECvH6
	 mqyf8KL4adjsPyf3YPAa76B0pObhJBn120PyyZlKlM4dnja4hG25nT1arZVvr/sb/i
	 WGimLVrhUh06S96dguvz91KWs5aFjzmg1jFhX7DvUhkEAeoHBDjtHOz8HAf+G6BJPG
	 cGOGea7K5Y5eILSXmue4/57o999jAdUODF+KMgSI8u8Yr2aiqrLEmERl1DsV5LQtcX
	 iIACt9lUuUiLvRBqqkbmc4VBC/jRaEI+gNLNHYI5Oqg+VIxArIRSgKpISYaPX00whY
	 w1kN1IuK+wB9w==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v4 0/3] SUNRPC: Reduce send-side lock contention for NFSD
 TCP sockets
Date: Wed, 09 Dec 2026 10:20:56 -0500
Message-Id: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPwW6DMBBEfyXyuaa7SzAmp/5HlAOYBdxGJrJdK
 1XEv9emUtUcettZzZvZfYjA3nIQp8NDeE422NVlcXw5CLP0bmZpx6wFASlEamVIJpqbdHyPciJ
 QSjMAjSgycfM82fuedr786PA5vLOJJaI4hj6wHHzvzFJWhq+vbgqjjByidXOxLDbE1X/tFyUsU
 Xs5EDTYNC11ldJHlCgz/PbB3vG1Wv0sSmGiP34EVHlqKqobVevuH6T+RZDg+b9US5Bdq2nQHYI
 m8wRv2/YNdcg4KT8BAAA=
X-Change-ID: 20261127-svctcp-next-f20668e002d1
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=3977; i=cel@kernel.org;
 h=from:subject:message-id; bh=2mjM27cRW+ySFoxDpQnGDZ8WDQwDIAhVKV5BpIkOigY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGXHb0lHE4Ts8JO4eQO8PiGeywhC/olDBQd0ZT
 qtl1beyAx+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxlx2wAKCRAzarMzb2Z/
 l1MzD/91It5LGhiXSkdAqIAm7oIDIVu/+wmVP1gM7dPwxBmM9v3HXdzb9KdMxltRv1T0b0RqsWa
 4ISsfWAHRyZkAnSqwUelisMvx4lBUdd5cDyzPPqlHxPv4WSFUSUmq4/i+NnHyXqnUUYxGt8JfLy
 qIxMDqwSQRAMoKNeAokzE+yOn94eyWNAa5zYEhHvqWgaS49ubqARWU5BK92ADPA/PIFGeCdN4m5
 U23Ofwndo1iLMpkdnO4nlMBDHpy/nxwz9/hdB0dkpu6zPbhJryf4hSTGpYwBBoxoVWXRFFtdkiO
 YcaNwaYs4zvRO/pSRO6HxGQugkkoBQLBWw/Io7KklVjCjmIj+zOiwq5GVtQf3hBKPldTe41eMM3
 GibJ/+B3BQ0bDfgrEQzKJ9kJ0hfYrFrw0UXDbifvYWDkIdxPKRrGMjOm9Xx/AbIXM8Iv+VP8Aed
 IgCyo7WP9ukoATG9JmgMkz5Cot3/Xs/OZpLwI43zzbu0pRAUk/ovLUw6AmFim2QNH3OP/Ktn7qa
 4lW1hIqN2Q7Jn6VuWBqtgWTYmh8pXnjUOzAQFVCHOa4njVemX1Hs1ULrOE5f8XHi/bJrz6zm/BQ
 sheljKkBVK6h4ky0gAHpVOcyxgSJEL47pvx6IHY+R1fYdKtiHN8T2MLs2xNKi5myrJdy9TJZBPM
 BhVrMHNw7do841Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

When several NFSD threads send replies on one TCP connection, the
threads serialize on xpt_mutex. A sender that finds the mutex held spins
while the owner runs, and profiling high-throughput workloads shows
about 15% of cycles in that spin-wait path.

After this series, senders queue their records on an llist, and one
thread, the combiner, writes every queued record to the socket.
XPT_SENDING replaces xpt_mutex on the TCP send path. Each record in
a batch except the last goes out with MSG_MORE, so a batch of small
replies leaves in fewer segments.

NFSv4.1 backchannel Calls share the connection with fore channel
replies. Currently bc_sendto() in xprtsock.c sends the Calls and
takes xpt_mutex on its own. Moving the Calls onto
the server's TCP send path comes first (patch 1), so the combiner
serializes both kinds of record. Because an rpciod worker can then
be the combiner, each combiner sends one batch and hands off to a
queued sender (patch 2).

Earlier postings also added a receiver kthread per connection on the
receive side, and a reviewer objected to the kthread. The receive
path now uses ->read_sock instead, merged in v7.4-rc1, and this
series now covers only the send side.

Tested against a Linux NFS client over TCP, with NFSD built with
KASAN, lockdep, and DEBUG_ATOMIC_SLEEP. cthon04 passed over NFSv3,
NFSv4.0, NFSv4.1, and NFSv4.2. A stress test ran 64 threads of
GETATTR, LOOKUP, READDIR, and large READ over one NFSv4.2
connection. During that load, writes from an NFSv3 mount drove 601
CB_RECALLs onto the same connection. Every READ payload verified,
and NFSD logged no warnings.

Tracing tcp_sendmsg() on the NFSD host showed about three records per
send batch. Backchannel Calls went out in the same batches as
replies, with both nfsd threads and rpciod workers acting as the
combiner. The record marker allocation failure paths were not
exercised.

---
Changes in v4:
- Disconnect the backchannel rpc_xprt on a closing svc_xprt (sashiko).
- Skip marker allocation once the batch cannot be sent (sashiko).
- Correct the retry path named in patch 1's message (sashiko).
- Link to v3: https://patch.msgid.link/20261207-svctcp-next-v3-0-9782b891082c@kernel.org

Changes in v3:
- Drop the receive-side patches, superseded by ->read_sock in v7.4.
- Drop the TCP buffer sizing patch.
- Drop the datagram usercopy patch from this series.
- Drop the XPT flag list patch, merged in v7.1.
- Convert the backchannel send path first, ahead of flat combining.
- Replace xpt_mutex on the TCP send path with an XPT_SENDING bit.
- Wait for the combiner without a timeout or a mutex fallback.
- Limit each combiner to one batch, then hand off to a waiter.
- Send backchannel Calls without MSG_SPLICE_PAGES.
- Restore MSG_MORE, with record markers allocated before any write.
- Link to v2: https://patch.msgid.link/20260210162025.2356389-1-cel@kernel.org

Changes in v2:
- Drop the affinity scope patch
- Skip user memory hardening for kernel-to-kernel copies
- Avoid invoking wake_up when the receive is already running
- Refactor svc_tcp_receiver_thread() for legibility
- Do not set MSG_MORE during batched sends
- Link to v1: https://patch.msgid.link/20260205155729.6841-1-cel@kernel.org

---
Chuck Lever (3):
      SUNRPC: Send backchannel Calls through the server's TCP send path
      SUNRPC: Implement flat combining for TCP socket sends
      SUNRPC: Set MSG_MORE on all but the last record in a send batch

 include/linux/sunrpc/svc_xprt.h |   3 +-
 include/linux/sunrpc/svcsock.h  |  10 +-
 include/trace/events/sunrpc.h   |   1 +
 net/sunrpc/svcsock.c            | 395 ++++++++++++++++++++++++++++++++--------
 net/sunrpc/xprtsock.c           |  69 +++----
 5 files changed, 352 insertions(+), 126 deletions(-)
---
base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
change-id: 20261127-svctcp-next-f20668e002d1

Best regards,
--  
Chuck Lever <cel@kernel.org>


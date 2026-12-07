Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681186;
	b=oi6GFZKgFgCOOGYOWhNTWZmfaGQfKdEpxPVmzRKcgrJkc46Tb+/xCG5NCbqEKzzo/n+a
	 ZSAfi4LlK9iU1v5QZn4o8kEFpu14Ai6r4ghB9KtYTPCBWIsN0cc+qt4XyiOY88BfM/6Ok
	 omoeV/uwl50uqjWAKpfUbthfx4XfSTuljvu9gZiXcuRri7nsVY+bV6y8Ce41kyML84XIo
	 Q/QDYXh/R+dmT2oeGCLxio3YQ9gpiXghREXQqKCuaJu/ua2VRnfFMO6L0QyEpeA/e5tB3
	 iz1lzfDgXGB1uhGwRiLhteHIDa9i4joIx/uy/FhG8h1A7zVNqlkCQ2iQPrs6kCXoJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681186;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E443YvhqtqWGrXA8B7H0ZRlo4u7+IO/YP/vids3LeqQ=;
	b=bow/iinmxl0OmbbaQfjP3iqhR0IjUM04ColawdfppOSy4oxXvUa/odblS6OijE7IkeQQ
	 9nSl4ToW89DIC6lpCuBd9hrDEweD2E7YsdEADIrtOPVq0mosajmzOAf4COjqNAXBM0t1F
	 EeXMa7HCcJYLupJxa6kA75iLny0UaBuIVkU/77jqGDPt1Klz0ic6RU13Ou5Znj8UDLoRp
	 OvkOpNSRVvTbFUGmagnvD2QaRuFvMvRBCeMsKDgwFcrOa+SZcxP5Fd81q8OOoKiLZoypm
	 ySi1wAtTjDjTlDv7neR8U9wgPFzPe5k/EmmFCcXrcwOaR27UBX2gqyMposBU599n9tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n23hkpZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B531606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 22:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n23hkpZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5D81F00936;
	Mon,  7 Dec 2026 22:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681186;
	bh=E443YvhqtqWGrXA8B7H0ZRlo4u7+IO/YP/vids3LeqQ=;
	h=From:Subject:Date:To:Cc;
	b=n23hkpZDlHdHMFzGr7lkgFhSLlFe0p3NEJvecutAQ0r4YA59bqRG9/gew0J5fmbSW
	 qJucgopiaOxUmK32fos0zBF8igbOrw+jBfXWbp4raaQwswBed9Yc4a5YqiToI/n3DP
	 ZfXOnDWEwffyp+fJSIKs1yokGB5ro8XgeeJOSh+JVdtQKrJOLd+0D39q2Qbhr8KLUJ
	 Ox1snJ/eh9viZQR3mGUWsrUbbuc2+qpRlinykDl8vx6OsBUNkrpG8FNOYazatEWR6b
	 TfkPRXZvuwncD7Z/sjRRi8EM4EZCHbR8Zna27BcyUlegUyS/za+Qw5goW/cOc4YSj7
	 myfD/fyiuqSww==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v3 0/3] SUNRPC: Reduce send-side lock contention for NFSD
 TCP sockets
Date: Mon, 07 Dec 2026 17:06:14 -0500
Message-Id: <20261207-svctcp-next-v3-0-9782b891082c@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OSw6CMBCGr2K6ttgZbEVX3sO4gDJA1RTTqURju
 Lstbly4m2/yv96CKThicVi9RaDJsRt9gnK9EnaofU/StYkFKjQAuJM82Wjv0tMzyg6VMRUphS2
 I5LgH6txzSTudv8yP5kI25oisaGom2YTa2yG/LN02vuNWRuLofJ8lg+M4hteyaIIctZQrVBq03
 uG+MNUWJMhkPl4peLoVY+hFLpzwRw8KTLp0gaU2ZbX/Y5nn+QNfhsTdAgEAAA==
X-Change-ID: 20261127-svctcp-next-f20668e002d1
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=3666; i=cel@kernel.org;
 h=from:subject:message-id; bh=xxrYV4J1da9/34u1t+iApPiMIyw+PwQquZOC7mqazmQ=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrFy3alxzfb4xuXax1zvqf2vV4hpwUMbAljJMhb
 j+5HI2ZVmOJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxct2gAKCRAzarMzb2Z/
 l/FjD/49Sf1s1+T9IyZVCrSre2YeduppuoWe9/eBnCUAXqEQXlkp+eqb6AX899sZaFYqu0ebA3R
 eR/3sxT6wcg/7AYQzcO3eLHgLy3LZd8ykNFxti/8o5t7nH5VS7egYN4BY/OVEAUn0KVMQ4GgJTF
 eD+PhXySa/vN9AUOYR3D5qfVlP2zlmopny7oeiJ3VjCIHJgkaIYHTFMhurbAjIo+FIJb5u5DQSk
 DfJwv5SNA4OS6PC/9SR/ot6qaJZc/4ljN76DSUEIAR4roBaQC7Ts7OaJVSOGYbgcj5BKR8N4mxC
 FllD3VLSXBh5anaHqU+FcIw4hTR095dqkVKcItLCVQAFNaPhv6pTtIuQX+M6PYp8pi1qEo824aA
 4hVy2fdMYTangE3GnwR+OfeNBtJwNar+cQI8DH0Ltwp/+kHXLaBQpq9Yejlro4Ml2TemGkCrd2M
 h48BvQWYFLHgJI19tKJQ4Assm+eJ6RXGM1vsK9C1zmgnILO3fvtgEo2DosVq94Y+FGhyiYSdTox
 75wwJFXTre1EoxNoN2G9+CxuOxhJN2Pnj3YyYT2LnIZjOIApNruh8PT6JW8w/VYpT8lM5AC0QFn
 Pmhmkm9/m4RhmBrCii54DgRoKDR0kpbFgRp2TYHoGt3T8cgLlIkKnkF8mwbVyyaL8kd0TDulvqw
 /8ig1lSPYO+LM1A==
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
 net/sunrpc/svcsock.c            | 390 ++++++++++++++++++++++++++++++++--------
 net/sunrpc/xprtsock.c           |  60 ++-----
 5 files changed, 338 insertions(+), 126 deletions(-)
---
base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
change-id: 20261127-svctcp-next-f20668e002d1

Best regards,
--  
Chuck Lever <cel@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019564;
	b=nVSMH3xNMj/QZlKmBrEnZiDsJ5O+2yoXAWW1qxoSsBQLseRzDFZNuqF/cR4QpLQy3a+/
	 E8kIlMCN2rvlZ43z+phwOgF8H3i5Py94lB0pkogt2kGYi02jy4K7mkhxzHxDFl21J0Bu6
	 20hXZnlmSwi1U+tNlEWkwp5URrNMNL+jCoi2JEanIHrdczHdCwHyNVaJeXRqKairddvJU
	 9To6E5/Kx5BZLwGjQ8MugVm4rGzfzpfEcBPphLqa6ElKNvXqkJ5IG08w0F1FCjwJWwXkZ
	 KhIMvoHaW4c7TrGgMlVyQSWHU1R1XxO0VGS8HVr1ITFE2Lb/+Umt1pMjHCGl0OL5Jug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019564;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uGnJU3ek/5oXz2890g9hwm/IgSeaLAe/Y9VtO7O6MYY=;
	b=h1eymvEpPdt8RbALBvkWGNRLtyWv2BGjs/O0ubGt3UL4zEuphZ0/6f408ni2Mgl0j68k
	 /NydK+Zx0VJF9/Pghg+tqzkR6HgkCql8AR9s1XOGbo6GF2u58ZDDCDVqS8lZ9UBxcFkaR
	 UoEQxUt4yBxGgPT27l9jvrmzbd4km/HvSCf0tkDcvOK8JvW6F/nxmHDpHIuYn6ONVvapc
	 uRP4wYlpDRgqmvdnImFgk/+G0PLRQBlZ7xJUKWyc70ftJtQquuDi900QBFB+Pr5jWgwVD
	 Sy+G4ZuHBjUJtpCDjIZxcB96TSZAIcyziKdV9Jd8YM3V99wnFImTHlZY3nivvJ0jatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+gyoIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB0606A325
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 20:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+gyoIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0F51F01562;
	Fri, 11 Dec 2026 20:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019563;
	bh=uGnJU3ek/5oXz2890g9hwm/IgSeaLAe/Y9VtO7O6MYY=;
	h=From:Subject:Date:To:Cc;
	b=j4+gyoIrhCEUXAheSMHcVzBFx6QxaFSKj2O8SfKgf+bHnttRpap4yBGdmQWlq7hpG
	 aTOTMFCa/kG6JhiBcfGCboM1HyEzygkivMZfTxJJMgcWrHxp97o1NZA/AQkke0sl+F
	 YSQpV+sjdWh70BxP4Ur6WWI5Ql0usA1l2UaO39cVAg6xGjbgY3ZobLofbP30eDJVoz
	 QIBb7IyvmPvcFJ/Q7Yd9FLLXo0wD//ZoYa8wi/pHLbTbQefPegW3gfEDH4yKKm7TeZ
	 r31dtOdRKc0ByMmwhUeJ6oqOdmPIEBtuB9+A/AeynQkwFcl8/iODyglgEakg9gdu0k
	 Wn+g8HRI+S07g==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v5 0/3] SUNRPC: Reduce send-side lock contention for NFSD
 TCP sockets
Date: Fri, 11 Dec 2026 15:05:07 -0500
Message-Id: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPwW6EMAxEf2WVc0NtQwLsqf9R9QDBQNpVWCUp2
 mrFvzehUrWo6s1jzZux7yKwtxzE+XQXnlcb7OKSUE8nYebOTSztkLQgII1ItQyrieYqHd+iHAm
 0bhiABhSJuHoe7W1Pe3370eGzf2cTc0R29F1g2fvOmTmvDF+e3RgGGTlE66ZsmW2Ii//aL1oxR
 +3lQKBQqZraQjcVSpQJfvlg7/hSLH4SuXClBz8C6jSpgkqly6b9Byl/ESQ4/reWEmRbN9Q3LUJ
 D5g9cPcLtEa4SDL0mo7QB5PEAb9v2DRS4kI58AQAA
X-Change-ID: 20261127-svctcp-next-f20668e002d1
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4220; i=cel@kernel.org;
 h=from:subject:message-id; bh=zYApuQ8AZ7MtzzBW1QbGGC+LRNknTnOfmT3g++OfIPg=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHFd2+5YsuXYuHwaTJWdkVzI30T/o6Pg0YSZrI
 IjneU+ILd2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxxXdgAKCRAzarMzb2Z/
 l6/CD/4ie0xAJn5s9K/Hy/dB2Sa13kdoPWbjeU8udJJxjZeewjlhmmNqQdGkzo49I707NIZMjOx
 Tw66yNjRCSLMY8KpH1tyA2dNGL4XrrUALA8JES+x2/ZsWgEJwA/keHElwLEeEPZZTBIvOV+GrQ/
 BrK8bDYCJzHBHb7HE6ZlpMkuWuBv3McxyJRqyPGw6rxmeIDcfGqHTXgKYCsDxbHbONqRJ2lEDgX
 Q+ITSv8Sy5SWzEMe+QCPoRStGlddgWiEy1leVNZr7uls6AQO1MyZQr5qUFST/ZMr6fFZZmdVZRd
 VEqhH7Jlt0Fd5H5cf0tnH6qlfB4AOIhrdJ3vPCNOr6tQisADN41WRKZ84lC82fDYQ6+t4PuhFgd
 EU+dDasqtcM8LQKu+932Nqf/Zq3up6TJRQFo0iQTie66CT/FRY66tKz1+1KkAcgRUNNHIO+GnVC
 bRTW6xk3+EdrfQ0eXS5UB1Ib/tjQ9XyACVLRsG4U6Qc6+0Jspzdtav1DqQHFAQifL/RR1QaLsRo
 VlvQyp5pvvpgxLvDcMGZrU2NUjVFSFqn6ixuVM3CzBO+hD2FDdi23ELGziFls2zW4HPNF32AtAK
 bCuVp7JYK790QkssLlmoFv911kd943+zUnvbnNnFQtAZqNXiojLAyf0ENnkS3Gq9m9QOEaqUAGo
 IEfW4Tjzo+HBNAw==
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
Changes in v5:
- Hold Calls on a closing transport until bc_close() (sashiko).
- Skip markers behind a record xdr_buf_to_bvec() rejects (sashiko).
- Link to v4: https://patch.msgid.link/20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org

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
 net/sunrpc/svcsock.c            | 398 ++++++++++++++++++++++++++++++++--------
 net/sunrpc/xprtsock.c           |  73 +++-----
 5 files changed, 363 insertions(+), 122 deletions(-)
---
base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
change-id: 20261127-svctcp-next-f20668e002d1

Best regards,
--  
Chuck Lever <cel@kernel.org>


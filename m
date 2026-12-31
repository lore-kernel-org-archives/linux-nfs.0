Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752339;
	b=G1dY2SP7W9Br8Xhvnka0MepPfiCJekj/dDLPOQUBS3N61pfRQLHXJOXJM7xjrOHktAwO
	 ytQoKd4U1TdZ/xFG1xTn2WTFKcs0dwzXcf97FvdIpdwEcV6ROPxKnsDgGCVOx4jTwo4tX
	 dndoLhs8cfTcb0PSTMpbXKK2bjD1CGlBn0avgCeQsB7l8wYWtU6s8jgvpgBjuQrV2Nrg0
	 Xm8dQpnk0Dsb2YUovDO7iCpfPx/FESqC7aQgVt+n5RawaSPEwzufp1+fNkWuk1AtYaHSK
	 q+g677CUZZfQOWFJq0DZJVxaXMcBN/zNrX3s4UuQMDHCCtS6yXPXrM7CKzJOc/L0cRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752339;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0LidaNC2lI7PAXz83WCMH7cNYYB8emzHQyRgv2Fjbj4=;
	b=krFblU/6RNzcPWOHLjU8dLYRc4MaoIaA+camQsI9RJZTJCoQ+Hsvp+KPnSsc/lYKPSk5
	 mJnkGBLC3arA6cpW5GokV9dRwjKc2DUOxLIG8J/rusy73f44fQkiv8RGl+aQmXI+JPdD/
	 PcFw654V3e2rxvf8UHxFpz4j9n2ifgda4bPJhm1eAxxxXivbBAoD+CfwJJQarBT/XkNic
	 j9jkaXX6iqcLteQ9mO2N4tNXacItAB4D6FD8gp81qIgE+iFUNfmlnm5rQtB9C1A8Hw48l
	 Yw6RDnuxFUggHPfTGtxkcyuzicvZPo3tBRXL0o9RMp/1jzW54QGPM3KX7/EfH3kl8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4B56Wi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615CC606A31F;
	Thu, 31 Dec 2026 21:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4B56Wi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22EAD1F000C4;
	Thu, 31 Dec 2026 21:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752339;
	bh=0LidaNC2lI7PAXz83WCMH7cNYYB8emzHQyRgv2Fjbj4=;
	h=From:Subject:Date:To:Cc;
	b=m4B56Wi5qZ1REubYzKoEAPMgEYSW3cm34E5MsO+bgMNMebvR4xuAjh+AVJfBUO7NI
	 MpAuwenzCIy7EVKoPeFxfWwxHu55ipNXwrSseVevsOUSztC3Vy/LPw5tQL6V9SHWsV
	 KeAzSyUpJlK3zoAdNmrdW8Fx4RJyQ6owhWLm4XRLdfkUMQcgFRH+hZd3/WUeLslHcn
	 M4U6xZywbqMdn09T3k7E5Yi+lTFafEgo/0rv8sTd/UyL5JaHgizkBINJc5xj5XjMKR
	 7mVovawOg9vFd8EIW2hwU3qm0pmdCOMO6K0r6oUC8+QNC+6l+kF/oz1HLkfzz8Oleu
	 wbqkBb6NewOgA==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v3 0/2] SUNRPC: Protect svcsock socket callbacks with RCU
Date: Thu, 31 Dec 2026 16:25:29 -0500
Message-Id: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OzW7EIAyEX2XFuUSYnwR66ntUPQBLNnQjssIEt
 Vrl3Qup1ENvnvH48zwJhhwDktfLk+RQI8YtNSFeLsQvNt0CjdemCWd8BC4YjanYe6Da23mawfk
 AgrTwI4c5fp2g949fjbv7DL70655wFgN12Sa/dCvNeKUlYInp1tdLxLLl77NIhY4hMBktlVFiA
 jMILQaQChiMRgJjEzNcMSkG3FN+eIrV4+bv1Nt1dbYNa1cV3pwkvVDlf0wFo1Ya9CDZOCij2xP
 QTAg+cRCqef+Q2e+08hN0HMcP/ZC2IzMBAAA=
X-Change-ID: 20261230-intake-8caf7f1bce13
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Bin Luo <luob87709@gmail.com>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4165; i=cel@kernel.org;
 h=from:subject:message-id; bh=YVqJQMgKxTeyqxZmJg4mEDD9skwc0VQpIvWwfSXGnSU=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNshLhhQAAcfECBvhZ4uXaQzQBaCZv6Wg7ff8x
 Mz8Sw2u4haJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazbISwAKCRAzarMzb2Z/
 l4+fD/9AJJWW1zT/cx/3J/FUGJol3x98itXL9RGK6+ZRDJn4j50Ycc3LzT0ruAea2XavbGeUtqh
 mi40jqLjycb3ntSEMkDzQQhnkUcknWS5tgeS0wspflgrAcrEKkdqwYgv2zlXNvq6MDNW/ZF8Lpu
 xwqDCpZDrhZ+KJ5s8ZoHhT5MnUSKObuxE3DA0F6FrCzb2QiNo6BxwryQqhLAr/fVFXgu8ozj3+m
 ao1+W9CrVTm2+cdXyacx8Ims363vJZ30qcRk6Z4gdvl9+j3EwpVe/10zLym/nPT/2w0Xa/mQFDN
 7SczwHv3S/aWxVKv3Fo5K9l+1AihLrBaREPMNhWChVW7wAqdycU9P9Fu/k19re6CGPGyGP6EbDj
 6oHNMwltfzKlTSg3riioc0IdBB/od6i3POcZsDTAP7J7XnLOtO43SMuQaQN4DsrHDlzrMeI9f4u
 62l+En03jXdei/k2ifjatGVpfmVMQOzUOd83cU+PxkSseGjk1PrQb3jwdGlNJojeQnuLyenT5/P
 3HfcQUJXeRIL/uqlPcpnwWLP5ehdHgGvJZrnJHJs+vmHOr6MZwxRshdN+ylY/1yWHT0CXDEw4VL
 Zy7NzDj9lvsWeF7EfxjUXGZvfLqSO2TniSDL0m4rC/jo5TnhVmIgO3tO5mpHXKPcIzZPSPriH+m
 KwhgZ+mv5ZcnXgg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Bin Luo found that svcsock's socket callbacks can be run after
svc_sock_free() has freed the svc_sock, and reproduced the
use-after-free under KASAN. Since a solution here does not need
to prevent concurrent socket callbacks, v2 of the series freed the
svc_sock with kfree_rcu() and added a synchronize_rcu() to
svc_destroy(), because a callback inside svc_xprt_enqueue() also
reaches the svc_serv and a svc_pool.

While reviewing Bin's patch, I found a few corner cases that need
to be addressed before it can be applied, so I've modified the v2
patch a bit.

The new wait in svc_destroy() is in generic code, so svcrdma and
backchannel-only services wait for a hazard that only the socket
callbacks create.

But it turns out that TCP invokes the callbacks of a connected
socket with the socket lock held, so lock_sock() in
svc_sock_detach() already excludes those calls. The callbacks that
run without the socket lock belong to UDP sockets and TCP listeners.

With v3, detaching a UDP socket or a TCP listener waits for a grace
period after clearing sk_user_data (patch 2). No socket callback is
running once the detach returns, so svc_sock_free() frees the
svc_sock directly and svc_destroy() is left unchanged. Waiting on
every socket close would put a service thread to sleep for a grace
period each time it closes a connection, and lockd has only one
thread.

This costs one grace period for each UDP socket and TCP listener
that is closed. On a kernel with KASAN and lockdep enabled, stopping
NFSD with four socket listeners took between 50 and 100ms longer.

svc_xprt_destroy_all() waits only for the transports on
sv_permsocks and sv_tempsocks. Currently svc_age_temp_xprts() and
svc_age_temp_xprts_now() unlink a transport before a service thread
closes it, so shutdown can return while that close is still
pending. I found the early unlink while auditing the close path.

Bin's reported race did not reproduce unaided, so I used a kprobe to
delay sock_def_readable() on the server port. With that delay, the
base kernel reports the use-after-free in svc_data_ready() when a
UDP listener is removed under a datagram flood, and when NFSD is
stopped under UDP load. With v3 of this series applied, the same
runs complete without a splat, and pynfs results are unchanged. A
TCP listener under a connect flood did not reproduce the
use-after-free on the base kernel, even with the delay.

---
Changes in v3:
- Add a patch that keeps aged transports on sv_tempsocks until closed.
- Wait for a grace period when detaching a UDP socket or TCP listener.
- Drop kfree_rcu() of the svc_sock and the wait in svc_destroy().
- Rewrite the patch description; Bin Luo is now a co-developer.
- Link to v2: https://lore.kernel.org/r/179851685818.406.5988451803327213506.sunrpc-svcsock-rcu-v2@b4

Changes in v2:
- Switch from sk_callback_lock to RCU (rcu_dereference_sk_user_data /
  rcu_assign_sk_user_data / kfree_rcu) per Chuck Lever's suggestion to
  avoid rwlock overhead on the TCP receive path and preserve callback
  ordering (notably sk_owspace() before svc_xprt_enqueue() in
  svc_write_space()).
- Add synchronize_rcu() in svc_destroy() before freeing serv/sv_pools
  to guard svc_udp_has_wspace() reading serv->sv_max_mesg during RCU
  grace periods.
- Drop svc_tcp_state_change() from the list of unlocked callers in the
  commit message (all TCP sk_state_change callers hold the socket lock).
- Update Fixes tag to 1da177e4c3f4 ("Linux-2.6.12-rc2") and document
  how the issue was discovered.
- Link to v1: https://lore.kernel.org/r/179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4

---
Chuck Lever (2):
      SUNRPC: Keep aged transports on sv_tempsocks until they are closed
      SUNRPC: Protect svcsock socket callbacks with RCU

 net/sunrpc/svc_xprt.c | 11 ++----
 net/sunrpc/svcsock.c  | 96 +++++++++++++++++++++++++++++----------------------
 2 files changed, 56 insertions(+), 51 deletions(-)
---
base-commit: 1c9cb9a08aea551c6a9bcd18808af955841c583c
change-id: 20261230-intake-8caf7f1bce13

Best regards,
--  
Chuck Lever <cel@kernel.org>


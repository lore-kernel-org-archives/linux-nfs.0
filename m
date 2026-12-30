Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660525;
	b=D/HxHevtANpDjwOy1P+TzMLpeX7j76bL7JRawvMMDEtbbOR6eCa7peI1C47LNqwj7+mw
	 wZHaCx7lQrX1a+UdTgqkGBY1nnigb2w63sLZe7AguyIejlVVD7LN6IiDtcGhUbpBtt7gQ
	 Symu5JaFot6pswK1by0fNrLPb35gOMLRXAVH/C5In+EBDytnsHSsxnu57TXdWT4rCLWB6
	 SFSIFrxKAWybWoQTh3uNSz/9xIwvZncJWZKJBFaBKz322rWJuPMv8ulwyR3X1lt4V79dB
	 ZYPOH9J0IFrkiH+/j25FR3qB2bdEfwwlEbMsdmQn/9WgA8P9cPz52lrf3tM/TOc87vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660525;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=On7//f508puFozfE8/aY/+z7mOnyQ6zPQ1TW+f95Ew4=;
	b=Yxjd25t3T+uInM0htXt8hP1IR6x/Qu7p17cT05K7Lp0sBQOGxyk/TqOqj3kS7yKslbBf
	 CppJrsa4fCtGU0v1juTWCL9ElsZP/pE90Y+db7S44UMy9vkgBTBWVT+HAem0ezrzi4bhd
	 qpmF3/YPT43d9lLotgBBFBvNngOvE6ZL63EObcxwQFamiCVTApAQzMwy8KcEwAj3BvX7V
	 DmAG1+QDbW8brQ/sPxxMhyfOD/cA3FQpb5p9XcgLt69sjX12plZ1jDu7/2JvgamaHwhAm
	 pR2PADhRx7vE3F6LfC2pkn9skYo6M3jyF1Lh5cKvCWM+YKxi3G+cVpumJvZVdbmQ2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RjCDua+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912DB606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjCDua+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645011F000DA;
	Wed, 30 Dec 2026 19:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660525;
	bh=On7//f508puFozfE8/aY/+z7mOnyQ6zPQ1TW+f95Ew4=;
	h=From:Subject:Date:To:Cc;
	b=RjCDua+/gJr3wtKjGeQ0iGiYeOhXfR74eIwIYT9TT0yO5lbUV6TgPybwMR9P0SXqE
	 lVmZiPlvldwHXlaRQEGUXC9FKsDR2Hcu97uvthxPHYsu+4TOS9AZA41XjmfREc+8DU
	 h4ex4MR628xs4FFla1fq2+YopBAD4PS51A1ATT9zkMieA2umGx63bnRnlQ5XlDZjAx
	 5v72+5ICs4bZVXG3KEWfYKf1syHLZBvb00a1GbYli8YVZK/uMepD3kGyOtlbSeqFH8
	 sABj9K98AU9vqfTUK1AF8IZrohFHVI2HJ+aK8Abujhu4izNPOzWHS6+PLCspv1N/2S
	 X028l9hsOtQpw==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v3 0/5] NFSD: Callback rpc_clnt setup and shutdown fixes
Date: Wed, 30 Dec 2026 14:55:14 -0500
Message-Id: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OwQ6CMBBEf8X07CpbpYIn/8N4oGULVVJMF4nG8
 O+2GBP1OLvzZuYpmIIjFvvFUwQaHbveR7FZLoRpK98QuDpqITOpUMoCvOUatAHr7sSwQ6PkFm2
 mcxSRuQaaHxE5nt6ab/pMZkghyaErJtCh8qZNJ0Pdeo4ciAfnm2RpHQ99eMybRkxRn3qF+abMy
 xUWZZGpLSBE/nCh4Klb9aERqXOU38j/4lFCBqqoLVrURuvyB5+m6QUucCbEEwEAAA==
X-Change-ID: 20261228-nfsd-bc-fixes-71c6241f0b51
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2242; i=cel@kernel.org;
 h=from:subject:message-id; bh=lhcvPpD4KtPpoQnunyZrIP4xU3vM/+Vdk9hDYMb2KcM=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGlV3pQ21KJxtxWxRShyzmz/WYrx1glM5Vyx
 WpCFmKoXhGJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhpQAKCRAzarMzb2Z/
 l1EbEACcnrdmV6Mwc/tDi3CV5YRx1qwDSC5moU+7UNSk/NfrBQSdAAgiHoEf1Adv0H91NXckHPc
 fheL7de1+QK1M0JJTShXvDQKMazF3sPE5xYCPOTkXu+qQU2EHhEhB3zwFhLtTkp0LZQDCmws05p
 T2lmY1ldZrc5+tpgvcoIMClAWYrubipB+Vr80SXtTsprvV16pNw8TqcSL4WZaldGcX7huvTRYPW
 GqOtrmmbgt7iiKxshyxykJ1kJWoS5T98U/tulB1W4wE7tYt3tKS8/oCkuzYlYp+kfrjTAjOZP9c
 cS0IquuMNUz3Hy9upzFmbW5Lk/8szMUBMiAMAbQ9yWgrinf3S3eny1XSgZ6HBPooG/lQNp6+qLC
 PzEekvGQY0LFmsTEJmYCdVbwAUzN6ocdyswyO97M1KFlasN2Wj0P5rCvAVFgKo01TYjtiurpv7V
 iwKJgqxi/IZnq2rLtNJ3ASxXwtRVqNhIDMkqnDcb6i6bLozWUdXbD1KuBpSrfIEI+bl+rxE/k40
 XR8fc+fSt8bVK3vdJyQH/EaOW3weiyznuHdN2vx62YWZl9ILLua653ywoYWSUzYB5Yz4CCSYVDq
 VzaywBvu1pAvcOiN6sYGHMl04waV9X2y/UBXktckjHpk9JJPzUBN2CrrznQX24TewUHnlsnpfuM
 Rb5ESzmKcv/oqEw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

These three patches fix defects that were found by code inspection.
None has been reproduced, although one has been reported
independently.

---
Changes in v3:
- 1/5: Rework how an unsent probe is detected and retried. (sashiko)
- 1/5: Correct two comments and the description.
- 2/5: Move the rpc_create() mutex from nfsd_net to svc_xprt. (sashiko)
- 2/5: Add svc_xprt_create_bc_clnt() to hold the mutex.
- 3/5: No code change. Correct two comments and the description.
- 3/5: Expand the rpc_signal_task() kernel-doc.
- New patch 4: Do not bind a backchannel rpc_xprt to a dead svc_xprt.
- New patch 5: Fix a referring call list leak in CB_OFFLOAD.
- Link to v2: https://patch.msgid.link/20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org

Changes in v2:
- Rebase on nfsd-testing.
- 1/3: Retry a CB_LAYOUTRECALL that got no rpc_task, via ->undelivered. (sashiko)
- 1/3: Test NFSD4_CLIENT_CB_REPROBE before test_and_clear_bit(). (sashiko)
- 2/3: No code change. Cite RPC_CLNT_CREATE_NOPING in the description. (sashiko)
- 3/3: Cut the wakeups and list rescans while callbacks drain. (sashiko)
- 3/3: Untrack in nfsd4_cb_done(), before tk_client is cleared. (sashiko)
- Link to v1: https://patch.msgid.link/20261226153959.1898064-1-cel@kernel.org

---
Chuck Lever (5):
      NFSD: Do not requeue a callback that rpc_call_async() released
      NFSD: Serialize creation of backchannel rpc_clnts
      NFSD: Wait for callback RPCs before releasing the backchannel svc_xprt
      SUNRPC: Do not bind a backchannel rpc_xprt to a dead svc_xprt
      NFSD: Fix a referring call list leak in CB_OFFLOAD

 fs/nfsd/nfs4callback.c          | 161 ++++++++++++++++++++++++++++++++++++----
 fs/nfsd/nfs4layouts.c           |   2 +-
 fs/nfsd/nfs4proc.c              |   2 +-
 fs/nfsd/nfs4state.c             |  17 +++++
 fs/nfsd/state.h                 |  20 ++++-
 include/linux/sunrpc/svc_xprt.h |   9 +++
 net/sunrpc/sched.c              |  13 ++++
 net/sunrpc/svc_xprt.c           |  29 ++++++++
 8 files changed, 236 insertions(+), 17 deletions(-)
---
base-commit: 3680e91eef4d9990df3fa4c8eb2da1f8d0f16a9a
change-id: 20261228-nfsd-bc-fixes-71c6241f0b51

Best regards,
--  
Chuck Lever <cel@kernel.org>


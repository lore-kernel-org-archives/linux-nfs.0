Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473021;
	b=xxblZCzT2QsR2I3uj37GMBbg4/PiK3a7ECe1II4X5oZAvn8rrWxGiTM5IJgxM3teqKgM
	 oDoj6fNkDkBO6P9k1iqIeW9wqiv9RYiwqelnm8r2Fp+LnkYSkdSUcpTfEEYnhdoUH3MGk
	 jQFwNJlsL5CcGqBxHYdKQfptW+AnbUSteUYWBiHjyXR5X7JcPLVkNb7hFX4QXmVgJ42Yz
	 YGDgu0Iex5lG4I4WvW47OA9rm0ZbJtv2xp5gTd0Thff42xLi5AGsMflBar7iq+uQAQEJi
	 EE66N98AXL5bnx22JAfIfxmq1XAM3qCO8QykXEqzwigqXRSAVJImLFWqKSKTZ1qQYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473021;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P+oKNd9n85BofrwDieG9Uppsw4w59XlCck1dLnW0x7g=;
	b=rBy6WqCegfEQZPmxy/Q8uQgbpy+BJId/ATxM58ZLRVCIKQApkzX4/8Y7MwSjEn63BWtD
	 lh4hE+hZ6i6VAIhBObmqw8WKyswAYEZr6ZfrAUnqfblBEEja/2A3m2oI3q7fdyocoZQjf
	 5nn96NpyV96Po6RBKs71gyKWJ40UCBFQwh7VOi9XAxGWOBhvsX8pL3BdSFP85VORC8Bef
	 6QIUwB7hmRkeH6+G5O5JAExKRPTXXBEZm3SQKr0I3heSmyhXD07p32B6okx/LUVWOrQTV
	 2CtIyDHTwQcMUKwrTpKndl954gThnEULG9tMwGTMBxQWZ07hr+lkwdlyf5kjZXG2Z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kg/7L+Y8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E19606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 15:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kg/7L+Y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6DD1F000D9;
	Mon, 28 Dec 2026 15:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473020;
	bh=P+oKNd9n85BofrwDieG9Uppsw4w59XlCck1dLnW0x7g=;
	h=From:Subject:Date:To:Cc;
	b=Kg/7L+Y8/+b6n8OpTR5lll3Cz8PdCJ8tpmlTUKWU/FbHJfCJ7Vn1ud0qjVGGrFLrS
	 b4xY1l+aa3dWS+SSL0HskfWS5qWGS6Nn2t+jaazCKGQNGJuwLsvC5W2z75TsDyGOzp
	 h5+hxZw7VhHUKAofhBzG45MdENwtcZpPCMfggghca/vWkBKb5MD/UfGWET/uEbqFWz
	 8KlzoOTGTAMxGnMa9HvyRR9Z7jN+6PAsm22QXgeRy6g0cjjFngHZIIzZWKyJp3QKjH
	 x5mxo9WNvaOWoAcl5I+GGUrJl2qgx5+3mW/FnTekMLBCDqaYtYtrUk6Sa2Q8zSyEfx
	 RXufdG5e+kgfg==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH v2 0/3] NFSD: Callback rpc_clnt setup and shutdown fixes
Date: Mon, 28 Dec 2026 10:50:05 -0500
Message-Id: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWO0Q6CMAxFf4Xs2SKdgOCT/2F4YKPAlAyzTqIh/
 LsbxsfT3nPbVTA5QywuySocLYbNbAPIQyL02NqBwHSBhcxkiVJWYHvuQGnozZsYzqhLmWOfqQJ
 FcJ6O9kVQbs2P+aXupH0siQnVMoFyrdVjHGmajnulJ/bGDjEyGvaz++w/LRir/udLLE51UadY1
 VVW5oAQ/OuDnKUpnd0gmm3bvnUM4wjUAAAA
X-Change-ID: 20261228-nfsd-bc-fixes-71c6241f0b51
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1369; i=cel@kernel.org;
 h=from:subject:message-id; bh=M3X6ioBEzwZPhBEKGNftNuQTIgOuu28YhX8zPwxZLMw=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMoU0x53xVb11gIkkXH46RcWVyh4on9p6R5vZr
 HxB3hUWraaJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKFNAAKCRAzarMzb2Z/
 l7aDD/4gJTvZxeq4/c21pV7u8JuIEqhz/7CmP70Syvjq5kkNrq2wEYQF2hxtinHgTkF8LTrKgCL
 fgh3CCFyTHEwxcdGQA3YJkSU14xadSoEIgzwUIPfuIQrGxqvJHfJEkntVeUBqyRjeBk24jx04AG
 Y9kgVykxNONZSohRoxdIc/YlIJKcVner+UnmfyuLRID1QnnWXrb/SXBT0awsKv+CgQ8DODkFLFo
 rUSkXw5kjxtL9pPXKKzNLtQEx/znKMCasO99RlaYxc/g41ykE/TAf96CwDSU1/Y2YRDSx/YWgnq
 /kHvkqaHBF25gJEap8lZ5q5O2+Phlvl86hlJLMzjDgynw3s8BEqL7FvRPe9KhfwlKWDwpEwUJ+H
 pPL/mkertedvHDJt8ngFjgHEh7uvVQZ7q5CaNIEUHdIY/bCoaSL3gz4F4cRlOJv8dAEb8x7BBo8
 wqea5dOfdHmnrxwfmMqa4Tj9YO0agNrwD0KGXpWG0GpFZuRP1wsWkMZLJbxjz/N2SZER5mrlU5l
 YsRkwA3EhYB9/AowCtKAsB6qafVdX3nIrMRRgiwTeWlreHMVFaDDxl9rKTkSCO9INmuWR8rz73G
 tsTicZshL7PZ/jPkkItEyvem71yxyCBG/FvQC3j1rC+RmO3KcX95U+tUEHt1VLJdgNgzA4at1Fu
 kPkpyQkDhuy0v6A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

These three patches fix defects that were found by code inspection.
None has been reproduced, although one has been reported
independently.

---
Changes in v2:
- Rebase on nfsd-testing.
- 1/3: Retry a CB_LAYOUTRECALL that got no rpc_task, via ->undelivered. (sashiko)
- 1/3: Test NFSD4_CLIENT_CB_REPROBE before test_and_clear_bit(). (sashiko)
- 2/3: No code change. Cite RPC_CLNT_CREATE_NOPING in the description. (sashiko)
- 3/3: Cut the wakeups and list rescans while callbacks drain. (sashiko)
- 3/3: Untrack in nfsd4_cb_done(), before tk_client is cleared. (sashiko)
- Link to v1: https://patch.msgid.link/20261226153959.1898064-1-cel@kernel.org

---
Chuck Lever (3):
      NFSD: Do not requeue a callback that rpc_call_async() released
      NFSD: Serialize creation of backchannel rpc_clnts
      NFSD: Wait for callback RPCs before releasing the backchannel svc_xprt

 fs/nfsd/netns.h        |   3 +
 fs/nfsd/nfs4callback.c | 150 ++++++++++++++++++++++++++++++++++++++++++++-----
 fs/nfsd/nfs4state.c    |  18 ++++++
 fs/nfsd/nfsctl.c       |   2 +
 fs/nfsd/state.h        |  20 ++++++-
 net/sunrpc/sched.c     |   8 +++
 6 files changed, 186 insertions(+), 15 deletions(-)
---
base-commit: 3680e91eef4d9990df3fa4c8eb2da1f8d0f16a9a
change-id: 20261228-nfsd-bc-fixes-71c6241f0b51

Best regards,
--  
Chuck Lever <cel@kernel.org>


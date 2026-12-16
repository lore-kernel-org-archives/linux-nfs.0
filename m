Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450419;
	b=TN/pNe7mQdoEz8QpKUa2UlZv4tATIWdo7SzQJgotBmv52x4mh2eBdXgu0oA7tIwqszRF
	 xw0uACLpGQ+Ufgb8nxAPfroRGL2Xrx+U1tEq6qehU6Bx7XESDqYEpiQfJ42QjOsBNcIIe
	 JULpDrIllJdxqYIQkNNWYl4K/9f6EhZUvre1O9RhP++R0ZbxzlVkAvqa8AWCTYf/7t87I
	 vnoN3MuSuQ6fvU2+TOcnRzTnwSnnKQra7NsQCBWzfr3vVjELj8cUdGaB7rnKkqmK3dfLx
	 xGWEsGJHwjCtSS+C8kC8jQ41UQZkboCzra6WCMtVKbtFlwxzSRPXXu3CyUj3Uel2LEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450419;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e/okJxdYl6o7MgkiPJs63Ys48ylv6y+1w/bEVriJN4E=;
	b=VFDdxbFYy5St9udl3/ObcOh3VXwWOFVD1NnLq8n9XbhFc8KsPsnSR8Ws9RAN1fXYMHYT
	 P2wHN1mI8MaNuTTRcbpycx3oCOKqnbTJdTae7CPPkNlY6ZUqFNGZFHaTrvfHVRnC3rLoY
	 FC5aVOrp/mpaVD59DclS63RrkNv5JSkXMFxWNjhB6rzofqx5wf8e0POX8LAt6HYYv2YoX
	 7Zl/VZUO98wiN8DeHy153XHBG9pgKEKlW9CzXAFlf8WqdBVZ6ttCWbDsLRmVeQDqbVvNr
	 5JWrSoiv2R+Vsi5BEmg7PQWobM6LCi5y1XoMCGvXwQJKUtRiB77AiEhUBGBa+LIhaJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=k1trfzvV;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B57606A31D;
	Wed, 16 Dec 2026 19:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=k1trfzvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=e/okJxdYl6o7MgkiPJs63Ys48ylv6y+1w/bEVriJN4E=; b=k1trfzvV8Zwy8kfiWS2hID7+Mw
	H5xxmTw/tyctPtJllxXcORpoNlIeaZmfZFqX7UPPhDK69P82UTFf4vr2TMVcOqWVxlnDTwcRCFNrj
	8NoDl1Er107hmYyticYohGGfB20L9shcPEKK3DzuyHyyGV2hrDVrx5xTqlLgItgZsb7dwEPLc+AMe
	g8INk3vP8I/Oe8QVLzshWjjXuCCkcAkiUE55+pWDMnBhtUVlegpkkDAXA56t9LhGOcXlMrPiWw3j1
	ZZEEBbktVx9n2TD71S4HmuEXj4CkXM428PALChfTZ96NAuKwyXljdJ3UIQDewwHwabFjKKtganFCg
	5UNDh0ZFP0XxYipp+SqAxr7LYVWlzp/HdaYjtwFy1n43lgdRrsXo10klqb45jTPrxMM0UwksTKXZr
	dXGy+9pESeP0hR3TJWNB8IrQ0aMF9/vgqKZYvvtJLFJSRWiT5INRfNFAHJ9iRlk1xA49dfJmbvi6s
	kESh3YLqlsdmstuLLpZylPZj;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xduxe-00000003o3C-3kOd;
	Wed, 16 Dec 2026 19:46:50 +0000
From: Stefan Metzmacher <metze@samba.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: metze@samba.org,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Yunseong Kim <yunseong.kim@est.tech>,
	Yunseong Kim <yunseong.kim@ericsson.com>,
	Jacob Moroni <jmoroni@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Sean Hefty <shefty@nvidia.com>,
	Ammar Ratnani <ammrat13@gmail.com>,
	Chuck Lever <cel@kernel.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Li Xiasong <lixiasong1@huawei.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Trond Myklebust <trondmy@gmail.com>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Yue Haibing <yuehaibing@huawei.com>,
	Zhang Changzhong <zhangchangzhong@huawei.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Tim Menninger <tmenninger@everpuredata.com>,
	linux-rdma@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] RDMA: revert the forced disconnect event, report a DREQ that can't be sent in ib_cm
Date: Wed, 16 Dec 2026 20:46:43 +0100
Message-ID: <cover.1797450146.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

commit ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ
fail") in v7.4-rc1 forces RDMA_CM_EVENT_DISCONNECTED whenever
rdma_disconnect() can send neither a DREQ nor a DREP. That also happens
for an active IB/RoCE connect that is still waiting for the REP, i.e.
for a connection that was never established, and after a connect that
already failed with RDMA_CM_EVENT_REJECTED or RDMA_CM_EVENT_UNREACHABLE,
which RPC/RDMA doesn't expect, see:
https://lore.kernel.org/linux-nfs/f491838c-f364-41a3-b886-ec75d281bf03@gmail.com/

  - Patch 1 reverts it, as Chuck suggested:
    https://lore.kernel.org/linux-nfs/426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com/
    Leon, Jason: please take it for rdma-rc, so that v7.4 doesn't ship
    the regression. It doesn't depend on anything else.

  - Patch 2 is the replacement in ib_cm, meant for rdma-next (v7.5)
    and stable: if ib_send_cm_dreq() can't send the DREQ of an
    established connection, ib_cm moves the cm_id to IB_CM_TIMEWAIT
    and only reports IB_CM_TIMEWAIT_EXIT later, which rdma_cm drops
    while still in RDMA_CM_CONNECT, so a caller waiting for
    RDMA_CM_EVENT_DISCONNECTED after rdma_disconnect() waits forever.
    That's the long-standing problem ba88a28b47a7 wanted to solve;
    e.g. SMB Direct in cifs and ksmbd of the stable trees 6.6.y,
    6.12.y and 6.18.y still waits for the event (mainline doesn't
    since 4ca76b89917a, which is also in 7.2.y and 7.3.y).
    It's now reported as IB_CM_DREQ_ERROR, which rdma_cm reports as
    RDMA_CM_EVENT_DISCONNECTED, in order with the other events ib_cm
    queues on the work_list of the cm_id (a DREQ that was posted but
    not answered is still reported directly from the send handler, as
    before), only for a connection established in ib_cm and only once.
    It applies on top of patch 1 and to 6.18.y and 7.3.y, while 6.12.y
    and 6.6.y need their own backport, as they predate fc0856c3a325
    ("IB/cm: Rework sending DREQ when destroying a cm_id").

  - Patch 3 is a cleanup for rdma-next only: it uses the helper patch
    2 adds for queueing on cm.wq in the remaining places as well, it
    isn't needed for stable.

Ammar: your patch is replaced by patch 2, with Suggested-by.

The v1 patches that let rdma_disconnect() abort a connection that is
still being set up (ib_send_cm_rej() cancelling our REQ,
ib_cm_reject_pending_connect() and the rdma_cm patch, together with
preparations for srpt, rtrs and srp) will come as a separate series
after v7.5-rc1. For RPC/RDMA they depend on "xprtrdma: Wake connect
worker on device removal" from Li Xiasong's series (its two
predecessors are in linux-next already), and the iWarp part follows
on top of them.

These patches were developed with the help of Claude (Anthropic),
which was used for code analysis, writing parts of the code and the
commit messages. I reviewed all changes and take full responsibility
for them.

Testing: on our RDMA test setup with RoCEv2 (rxe, irdma and mlx5) the
three patches were tested on top of other pending patches, without the
v1 patches for aborting a pending connect. The runs did a forced
disconnect of established connections by removing the address or
setting the link down, also with cifs over SMB Direct (dd, reconnect,
xfstests without new failures). The IB_CM_DREQ_ERROR path of patch 2
was exercised with a debug-only module parameter, which isn't part of
this series, that lets the DREQ allocation fail: rdma_cm reported
RDMA_CM_EVENT_DISCONNECTED with -ETIMEDOUT on all three devices.
IPoIB CM, srpt, srp, rtrs and RPC/RDMA were not tested specifically.

Changes in v2:

  - New patch 1: revert ba88a28b47a7 for v7.4, as Chuck suggested.

  - New patch 2: report a DREQ that can't be sent as IB_CM_DREQ_ERROR
    in ib_cm, instead of forcing RDMA_CM_EVENT_DISCONNECTED in
    rdma_cm. That avoids the problems Sashiko and further reviews
    found in the forced event: it came for connections that were
    never established, raced with the REP and RTU upcalls and
    IB_CM_TIMEWAIT_EXIT, could be queued more than once and came
    early while our DREQ was still outstanding.

  - New patch 3: use cm_queue_delayed_work() in the remaining places,
    split out of patch 2, so that the stable backport stays small.

  - The v1 patches for aborting a pending connect are deferred to a
    separate series after v7.5-rc1, see above.

v1: https://lore.kernel.org/linux-rdma/cover.1796215022.git.metze@samba.org/

Base: linux-rdma/for-next (54d968ac9ab7).

Stefan Metzmacher (3):
  Revert "RDMA/core: Force disconnect if DREP and DREQ fail"
  RDMA/cm: Report a DREQ that can't be sent as IB_CM_DREQ_ERROR
  RDMA/cm: Use cm_queue_delayed_work() in the remaining places

 drivers/infiniband/core/cm.c        | 273 ++++++++++++++++++++++++----
 drivers/infiniband/core/cma.c       |  34 +---
 drivers/infiniband/core/cma_trace.h |   1 -
 include/rdma/ib_cm.h                |   8 +
 4 files changed, 246 insertions(+), 70 deletions(-)


base-commit: 54d968ac9ab784aa537ba93b7732b1010904700e
-- 
2.43.0


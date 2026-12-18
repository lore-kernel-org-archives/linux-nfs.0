Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579790;
	b=0oZBJxKBQ7My4vHFEesm8UFAw1d8AtufoVVgZOd6O7SFJb4nZhHbuoMYSwWs3kkxE7wt
	 X/4rsLrNs8wPBaJWj7DLmtNR3tHXFEvUxrCenv4YHqeWPqa/MhzvkgNvhCQegmO+TggoB
	 JiQCJUEjbf1PWzEybR83GewU+51c9Xef3fy8c7qeNNx5+mBP42UCX28Ik4sohzbEgLJYJ
	 ejKJBb4AnaMJ00bA3c+W8ylVZCtvEANvJK88XBzvOjU6e9B7uCqh5vMYRE5U760wuIcyM
	 9my9DCB2FFpkMbgd4MGpF10rua8+RVD/MqV/aoS+xjBl9yVVajRfFrfeVfIIyp13XyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579790;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CioVJZfHyGOFFefycVVNc1KTvyjkV9Q8S6bmD5ilegE=;
	b=giqicyt75pkqkW6+WMA9+Uig+3BvP2/IxmTYbzLpdZIE1uej6Uha+D6nKVOMA9gEqs78
	 +B8FK8xqTecaObnpzWysV+KxjWCYKcLo7h4PB7ujnUvuWiSM2ugLgsnRV9m8UmpQeymdN
	 I42Mms/KpliAv6PD0iMLKa9Fi7E9VdfOxDkVpWmTdzme691zqWz3d7imHHOd4DKQlWwAd
	 OskDJo6+3X45Qrc0A9/WrdoZcjab6gfic/ayZjEGBTD6OF0P4Y7jjL12IKQJlwL0T1A0B
	 maJsUt3ID3uNFPNStLlZ/l+Xg5xpGrHepRwdwA/pgH4oUdsD07UnoD5f6aQPk9BsbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kN2+8fEC;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B031606A32E;
	Fri, 18 Dec 2026 07:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B031606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kN2+8fEC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ci
	oVJZfHyGOFFefycVVNc1KTvyjkV9Q8S6bmD5ilegE=; b=kN2+8fECB/AM2IDRbo
	sumR6SpHRCNyDhT/DYnCxLmOkKtn2x0WiKkC3fUcvEQ+/eEKq+FkVTqfHWbkbwLO
	AGQiwzrKDshfCFcd59ENib1OtzkuA58HlPIf1y5smT05+k+5FHqMQ08xFMGXtDBn
	N9DTdzB3vz/HpNnHbJRQBGYek=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD319Hq4yRrG4wrPA--.19310S2;
	Fri, 18 Dec 2026 15:42:35 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: cel@kernel.org
Cc: trondmy@kernel.org,
	anna@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH] svcrdma: bound Read chunk allocations
Date: Fri, 18 Dec 2026 07:42:34 +0000
Message-Id: <20261218074234.141022-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD319Hq4yRrG4wrPA--.19310S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF45CryrAw4fWFy8XF48tFb_yoW7JrWrpF
	17KrW0yrZ3tF17Ka47Ka1Fya1Yv3Z3tF4UJryDGas3A3Wvgrn5tayIqa4jvw4fJrZxuF18
	XFsFg3W3CFs8AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZZ2fUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwwYJmsk4+z7FAAA3S

The RPC/RDMA Read-list decoder allocates each distinct-position chunk with
capacity for every segment in the list. A peer can therefore trigger
quadratic retained memory and repeated position-list scans with a small
transport header, before the generic RPC layer validates credentials.

Sort decoded Read segments by position and original wire order, then allocate
each chunk for only its own segments. This preserves the existing chunk and
segment ordering while bounding retained chunk memory to linear in the Read
list size.

Fixes: 78147ca8b4a9 ("svcrdma: Add a \"parsed chunk list\" data structure")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: current-HEAD baseline and patched QEMU Soft-RoCE request at the
        default 4 KiB limit; both kernels returned the same RPC authentication
        error, with test-only instrumentation measuring 684,032 versus 10,688
        retained bytes for the parsed chunks. The patched run also used 4,032
        bytes of temporary descriptor storage. The 64 KiB patched transport
        case did not return a reply and is not claimed as passing. Earlier
        exact-HEAD KUnit allocator tests passed 3/3 on baseline and patched
        kernels; W=1 object build, full patched-kernel build,
        git apply --check, and strict checkpatch passed.
Reproduction material: https://gist.github.com/shaos26/d5ec75794c8db61f05b9e3afa78b489b

 net/sunrpc/xprtrdma/svc_rdma_pcl.c | 83 +++++++++++++++++++++++++++-----------
 1 file changed, 59 insertions(+), 24 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma_pcl.c b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
index 8623722790f21..5d99b12e28c2e 100644
--- a/net/sunrpc/xprtrdma/svc_rdma_pcl.c
+++ b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
@@ -5,6 +5,7 @@
 
 #include <linux/sunrpc/svc_rdma.h>
 #include <linux/sunrpc/rpc_rdma.h>
+#include <linux/sort.h>
 
 #include "xprt_rdma.h"
 #include <trace/events/rpcrdma.h>
@@ -40,16 +41,24 @@ static struct svc_rdma_chunk *pcl_alloc_chunk(u32 segcount, u32 position)
 	return chunk;
 }
 
-static struct svc_rdma_chunk *
-pcl_lookup_position(struct svc_rdma_pcl *pcl, u32 position)
+struct svc_rdma_read_segment {
+	u32	position;
+	u32	handle;
+	u32	length;
+	u32	order;
+	u64	offset;
+};
+
+static int pcl_read_segment_cmp(const void *a, const void *b)
 {
-	struct svc_rdma_chunk *pos;
+	const struct svc_rdma_read_segment *seg_a = a;
+	const struct svc_rdma_read_segment *seg_b = b;
 
-	pcl_for_each_chunk(pos, pcl) {
-		if (pos->ch_position == position)
-			return pos;
-	}
-	return NULL;
+	if (seg_a->position != seg_b->position)
+		return seg_a->position < seg_b->position ? -1 : 1;
+	if (seg_a->order != seg_b->order)
+		return seg_a->order < seg_b->order ? -1 : 1;
+	return 0;
 }
 
 static void pcl_insert_position(struct svc_rdma_pcl *pcl,
@@ -153,32 +162,58 @@ bool pcl_alloc_call(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
 bool pcl_alloc_read(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
 {
 	struct svc_rdma_pcl *pcl = &rctxt->rc_read_pcl;
-	unsigned int i, segcount = pcl->cl_count;
+	struct svc_rdma_read_segment *segments;
+	unsigned int i, j, nsegments = 0, segcount = pcl->cl_count;
 
 	pcl->cl_count = 0;
+	if (!segcount)
+		return true;
+
+	segments = kvmalloc_array(segcount, sizeof(*segments), GFP_KERNEL);
+	if (!segments)
+		return false;
+
 	for (i = 0; i < segcount; i++) {
-		struct svc_rdma_chunk *chunk;
-		u32 position, handle, length;
-		u64 offset;
+		struct svc_rdma_read_segment *segment = &segments[nsegments];
 
 		p++;	/* skip the list discriminator */
-		p = xdr_decode_read_segment(p, &position, &handle,
-					    &length, &offset);
-		if (position == 0)
+		p = xdr_decode_read_segment(p, &segment->position,
+					    &segment->handle, &segment->length,
+					    &segment->offset);
+		if (!segment->position)
 			continue;
 
-		chunk = pcl_lookup_position(pcl, position);
-		if (!chunk) {
-			chunk = pcl_alloc_chunk(segcount, position);
-			if (!chunk)
-				return false;
-			pcl_insert_position(pcl, chunk);
-		}
-
-		pcl_set_read_segment(rctxt, chunk, handle, length, offset);
+		segment->order = i;
+		nsegments++;
 	}
 
+	sort(segments, nsegments, sizeof(*segments), pcl_read_segment_cmp, NULL);
+	for (i = 0; i < nsegments; i = j) {
+		struct svc_rdma_read_segment *segment = &segments[i];
+		struct svc_rdma_chunk *chunk;
+
+		for (j = i + 1; j < nsegments; j++)
+			if (segments[j].position != segment->position)
+				break;
+
+		chunk = pcl_alloc_chunk(j - i, segment->position);
+		if (!chunk)
+			goto out_free_segments;
+
+		list_add_tail(&chunk->ch_list, &pcl->cl_chunks);
+		pcl->cl_count++;
+		for (; i < j; i++) {
+			segment = &segments[i];
+			pcl_set_read_segment(rctxt, chunk, segment->handle,
+					     segment->length, segment->offset);
+		}
+	}
+	kvfree(segments);
 	return true;
+
+out_free_segments:
+	kvfree(segments);
+	return false;
 }
 
 /**


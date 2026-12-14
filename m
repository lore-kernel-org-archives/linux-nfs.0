Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244959;
	b=RXK9XJ+ivvEPEJFG4zGoaXYtJHAfkL2uI/q/D2JJ6DeG/eBVhUW5rYrjRw5RvdGOoig4
	 I6Yx0hKiiqw7ae0YvEwYEtr83SRRB7eXKMb7tSpT+F5Kdgd1Cg63osWAazchC+M5Aj0CT
	 GPPGewbfLyBOwWrFsi/Ua04f7596NSF8/W5a4nPmXTi6S+qanUJsaAjLisNjIXSubi0RG
	 sZwZ45EHJJ3Wzby3Zy5NZrxgQRFEkL7iZpTp7gW5cV93j3yJdLJoihK8EGl2HRr+h3DPk
	 XYn/J3mkT/kVj3ktxlhGoiUz3SjhAiMu+wc2XzWt+jPHQe5rUUTitUi6cw75JkpQthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
	b=b3gljgm8wXkQgyM6A+m3s/jFRtbpFJCGl3nFUjatiZOhSkFNEje9fByaIo1ueqdBaO3j
	 6ptUVzFkCh2uuHPK91usS9bLonSOo/0erYVBJs6sXiaaYpDVxq5WgwwAxBrI27z9YeL78
	 zNy1zcNK8iuSfeWpvxVP/qTh2Z3Qao5cDsTfchuXG09PmTZ4xPCltueb96FuduUQyPHGq
	 pebAqvKg5cw4uMBW2cFndARCo3o6+sh9Umxs862DjWohh85lpuXRPE3knezZR7zrL/Fx4
	 LNMzp2lv5G+HQ7a5nmlnNnYbXWLqxwbRgNGc/3pg7fX1iLYwsfXnV7oGR7xtxPAeXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVUGHe7D;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337CF606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 10:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVUGHe7D
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3915359a12.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 02:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244958; x=1797849758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
        b=WVUGHe7DYMs+DLpcNiX0btz0FqKN66nLSKZr1mZxSvrCWqVeSUoES+Rmb2dgKSkwtF
         Ac2RrdsUv3iOfzkU5JhrXPYPEyzWqvN49u4DGtie+5sOYt4N5FecizBtC2JjI29sFmV+
         RCgHXXO0pDTf+Vkaxlae0PYt4297D5mAMSCzog9aAtrauX0d2Ns9hJGjqhkymgKCjPoF
         Qj8Vp31+n3//UoRzybrQb2NSiUa0Vttzd5jidTOuYzDDjO5o/sjQPiB4EEPUuYAJNA6A
         g2c9lms6h60iK7+VJhgX8lp9qvQXZumjNaZOga+yiRPVUfHbWOXK1hO58PejLCm5iPX0
         q8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244958; x=1797849758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IKolk7MsQGnN1VLpZ+WbQU2fvf1AFy8tP/nAQUZ4kNQ=;
        b=wpwULMpCHGTcCYWdm4TWIHpPM15qU5EN6lvrPK5oUglsDscac47QSDXCjFGNFLIYLv
         anDNfbWAgeBzAbKEHIXpTzZg08yalTXoe3cYwztsHS6JKZydqRRKEIcqZomeIzmrzbsl
         u1OgMEybZQQkBQsOHxLpOB/Xe0WSNmt/+CmHxyFML9naHxmAgdiGk8lseNdDwVG2yE5D
         YezKnNSOmlpxysUj3MqRERnrKWQHGJ9TWYLexrk4t20eHa5/03hj3BtpIo5hqwycVCvE
         yMi1tjwfQf4sAqGEHvm67qgJV1qj+z/k4PYtYd9sIpzgS2yRCkScXVRWcOAAH/NIQn41
         6GPw==
X-Gm-Message-State: AB4q+uH8b1W1dUOYm6sAk0QfHqh0oVCbK0H/+9qhUk5KMtzTjNis+V/8
	Y6Vx4V6b7AD1g/jSpNny7swjZ4OTjiWhdiW/WmvxgdbBSb1/JjyUI0ON
X-Gm-Gg: AZFdTZcCmR56m+yAkxNJpLrDP4prEhfFsV0v8ZvGZhmsdtUQs0+wcobCEW8vdmnLw2e
	HYQIvEFMRdAakoAZgDfOTkDnBIrsuOTTBep7CZMNtmhin1hmNruc/lxQlYnoL20ddTGQRNT7fGN
	u5+ICEcb3xeYqkz6Z1L8pmkJ+znVY9MOu7gnG+79ixIH7KW84YxsQAyG1VEsWJfEWa9QXUUQPhc
	rR6/WUFxghxptz1DEPuzllfwNKYjLxW/kiTcd4UyOYnbgzdrcG/vZj9Zvq01R6i1XG8cC3vZ0s/
	zNdVxjVnH/GwV3jAMa9sgVN1auDzaSMwrxsTJurxAJK31ohZL5V2DzgUgdu88gNSqpTFO8cnQfa
	qabA4bXJlBUFSScbKK6oQg0f3Vnvptul8+/7ZCL3fzjYZtSKcLiUx/M0uvisPbyjftTHJBuEr0l
	75atRAACLK26nFMLz/uH1xSQPnbDLlyOw40/D4eV8Mu8OK8JC5Zp0ddMx45PpoTonVUe7Gar9Bb
	x9sThy9q9dbGBrqk6TNkWpS/yvuAmCjfbs1RrkPJa1cgodL1IJIoB8zt7G9c6mpMybYm7RrKsRs
	T2OWyCAv18C2p7QIkI4pkk41F/VbDuD6NelE7wPaoTh8kgofgmNqRHMlxS2xmFTYqY8ChSybSdK
	it2b18Iuvjb0Chr+JcA==
X-Received: by 2002:a05:6402:ce49:20b0:6c1:e2d9:c7ab with SMTP id 4fb4d7f45d1cf-6c36ca4adaemr1779304a12.30.1797244957490;
        Mon, 14 Dec 2026 02:42:37 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f6d5sm1825971a12.24.2026.12.14.02.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:42:37 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSv4.1/filelayout: Validate stripe indices before truncation
Date: Mon, 14 Dec 2026 18:42:29 +0800
Message-ID: <20261214104229.215486-1-coderzeng@gmail.com>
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

From: Haibo Zeng <coderzeng@gmail.com>

nfs4_fl_alloc_deviceid_node() stores each 32-bit XDR stripe index from
nfsv4_1_file_layout_ds_addr4 into u8 *indexp before updating u8
max_stripe_index. A wire index >= 256 whose low 8 bits are less than
the multipath list count num (such as 256 when num == 1) wraps modulo
256 and passes the max_stripe_index >= num check from RFC 8881 Section
13.3. Also, cnt == 0 is accepted when num >= 1 and inserts a deviceid
node with stripe_count == 0 and a ZERO_SIZE_PTR stripe_indices array
into the deviceid cache until a later layout check fails.

Widen max_stripe_index to u32 and update it from the decoded 32-bit
index before narrowing into stripe_indices[], and reject cnt == 0.

Found by static analysis (Invar Verifier).

Fixes: 16b374ca439f ("NFSv4.1: pnfs: filelayout: add driver's LAYOUTGET and GETDEVICEINFO infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Verification summary:
  Entry:    nfs4_fl_alloc_deviceid_node() (fs/nfs/filelayout/filelayoutdev.c:75)
  Property: stripe_count > 0 (do_div at :220) and 32-bit wire stripe_idx < ds_num
  Path:     u32 index >= 256 truncated to u8 *indexp (:115) -> max_stripe_index < num (:135)

Tested on 7.4.0-rc6 in QEMU: (idx=256, ds_num=1), (idx=256, ds_num=256),
(idx=UINT32_MAX, ds_num=256), and (cnt=0, ds_num=1) were accepted before
and now return NULL. Valid boundary inputs (idx=255, ds_num=256) and
(cnt=1023, ds_num=256) still succeed, and ds_num=0 continues to return
NULL.

 fs/nfs/filelayout/filelayoutdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/filelayout/filelayoutdev.c b/fs/nfs/filelayout/filelayoutdev.c
index 5995f32f0..41540d317 100644
--- a/fs/nfs/filelayout/filelayoutdev.c
+++ b/fs/nfs/filelayout/filelayoutdev.c
@@ -69,7 +69,7 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	u8 *indexp;
 	__be32 *p;
 	u8 *stripe_indices;
-	u8 max_stripe_index;
+	u32 max_stripe_index;
 	struct nfs4_file_layout_dsaddr *dsaddr = NULL;
 	struct xdr_stream stream;
 	struct xdr_buf buf;
@@ -93,6 +93,8 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 
 	cnt = be32_to_cpup(p);
 	dprintk("%s stripe count  %d\n", __func__, cnt);
+	if (cnt == 0)
+		goto out_err_free_scratch;
 	if (cnt > NFS4_PNFS_MAX_STRIPE_CNT) {
 		printk(KERN_WARNING "NFS: %s: stripe count %d greater than "
 		       "supported maximum %d\n", __func__,
@@ -112,9 +114,10 @@ nfs4_fl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	indexp = &stripe_indices[0];
 	max_stripe_index = 0;
 	for (i = 0; i < cnt; i++) {
-		*indexp = be32_to_cpup(p++);
-		max_stripe_index = max(max_stripe_index, *indexp);
-		indexp++;
+		u32 idx = be32_to_cpup(p++);
+
+		max_stripe_index = max(max_stripe_index, idx);
+		*indexp++ = idx;
 	}
 
 	/* Check the multipath list count */

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0


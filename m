Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751229;
	b=3kNBX/7iqf584zuFA2EpUFK+dJtTHZL7maHnU2dGs/cTta/c86uAdb7KyZACCNeJURvp
	 /j7+V9esj6G/0eXCT0vD8VNBO0X/TMs0rElVImkQW3LpBKuBrRITyTTHDp54Xy8FGtMVN
	 iqJl/xUkxQ/YbU5jbkMCWxtN715GOwq+E9FcAKVyVNEL59Qn3Rky9Ws9zbNlxuPkerYLG
	 r0inIZaRtS6Jv6aLc9S+puszbJmNBlRThSjL2aYS+fivgur4weWkSvADx0tCzGQUBi/wZ
	 N/DX/tpCaT78Ii7tUkcsKWpiOTvL/Vw2cY0PGteyxmGoIs0M3cmhTDLtNep74HpTbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Epfg+qgpJKOFGt0vU6a05eg1HVKTOGC+SNkd7SWTL4=;
	b=1G4BKFy4Q7+XzIrMbNJyZB3//S/5mlgbgbhMZyz11ism6Gbrg3UeTqQJwNAWlDQW2rBf
	 QXbe2+nKe4nDlblA9t/XhY34DliF/z7W3+2Q0zJ2N+K7j0bmfwEecmFgd02MqSPBkgs7y
	 zn2Z2fMsp7lp08X+Fz0WMGFwclqpKjUaLW8liBJr5M7YZn/FbvXP++oanFq9V+A+x3XNb
	 MxX+6NCwNVQ4e3GBrMZYypg2kiHkMC5KJcN6yqi728LM2NwYkcAYD6zKHrDPB+P4RIrYT
	 wwz2ZKz4NUfCOOM6DyzDUfBDaQvDntl3NbOVe/DDFUZltSbMFCwef2IuwI2gc+oMYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=hEdFWGfI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334DB606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=hEdFWGfI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so702806f8f.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796751227; x=1797356027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Epfg+qgpJKOFGt0vU6a05eg1HVKTOGC+SNkd7SWTL4=;
        b=hEdFWGfIg3HqTtPsmo0nG0g71ZtqMruSB3WH1FEq7BSYmHZynzbe9r14zpcGd/yPkm
         21/fWETbDyxCiblq9tFBrdeiwsHU1+CvNRqPc0+spYKonIMhdKvsJ3tEX5hwquN197ff
         H/Kf4lBl36U2o5qhUFRVccvc1zb7feUV6ezI/c6+4nng+51kFsYRZ+PH40V9tvWN6Qel
         EcJ47sZk7+dBmhvWxyfQFRuafKlc5VpzcP6McP6kDLs4PRpduIaGclt4/EPWJvk9CFc6
         fFbAQKkntJdiywcE2tyNaee1UDlwAVgsDaNkvIpeHhG7wkG9qD1GrHZAGWi63zlYF55j
         caWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751227; x=1797356027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Epfg+qgpJKOFGt0vU6a05eg1HVKTOGC+SNkd7SWTL4=;
        b=TU2HPuGkK6/EQlaj9dpUCVHxIkyjJ7m32ckOmJyYXCVCzAvBh0jbtNZsUKSZntYffY
         UtKK302eO/Wu6/cWLpnqKUWcT+ynL2cCx09VUmDTELy8j2Ix8Hgx++wF9EAlW+61El3j
         bmPursFUe8DYBU2M8CsChAINYjqtC6njiySYrO/Q70+3baa/CcYFVTEznrmRl5bgGecZ
         MXpqBMLY7uZOvKGJy7o9pwLG7hLAeplPBI3bICmub8ogsrdRVT9/ka5CHemnwP+mR+K2
         wwT46QKBT7CflGLeT76qxwbQilWJatm8uHu9R0kA6A5cyyoVOIHAnefeOcFM1ebeKzs0
         cWCg==
X-Forwarded-Encrypted: i=1; AL+hErF2fi7cLVdDZ3pkregluxSCCN0XuFGCxvTWMYzVrOUqvCtwP6CJlc5eSUjIwvNrXEOiqaIJrjObYWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi98hIV0r820NPP6qvA+gCnjyWuKM99mzi+hQgI/yr4Brut5Zk
	hmH4UA/4SU0p97WmDNKC62SGbPvJo9N42TV/RVN1P954cD99GZin/3gghJ7Qbf0ZrRY=
X-Gm-Gg: AZFdTZeQ06hmbja9QL/3mOFR6jkXyw7Z2LCynI1qyoerW9scioQJKAr0eNTsVx1lyEY
	eTNMYSdSkaZburcuvKOGFEDL8R7FDuGBlteApG1fjn9Xq4mxbL6Hmc73u9mF2kYQTC0evG1pCOh
	84BE+ayIwh+Dv4C9mvFejpzX8/qROkW//FWgDQhwZIm73HxJ0PB7G0fQ66Bknd17uySk/82xAnn
	XDoHn+dZkVKAuPZHSIzdZZcmroaPOLaP6FrRottpneIOhjv240mN1HyPP6++MZgJe1L/zC0dy5n
	hwZkxsoTLlsPzD2ZgyGNciWMluA4X8y2nynOfUS1HIYsfG21ydFpjB+hUtQMwnhDZWtlr+5H0rQ
	bk4vf1w9Zv/9Gw+zmgCk6ZJ/KCPjpfgqlFTIMUBGXwGb4KVYFOmAqRv0LUnqnCYurHy/UnTYIU2
	GwtKbh0O0tOxzaWkgguabrrak870Zikcp5Q1+RJTtIBF9eQkQXwHmv9/vg/HbsNxp3o+oSO6Wb9
	QneKxsUsv0nh/57QzAu5JQ6FNAC+yS0cS5j4u8ZYlHamptKL3y/U3HUV8VgTpBMrE2XWPnc1K3J
	ON9bkTC2KFK/peHpZo1E3h0MZabp3n5LbvVjS7A=
X-Received: by 2002:a05:6000:2613:b0:4ba:a47a:f21c with SMTP id ffacd0b85a97d-4dd80ec0d52mr7989322f8f.5.1796751227647;
        Tue, 08 Dec 2026 09:33:47 -0800 (PST)
Received: from winnie.home.arpa ([62.4.45.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm418193f8f.13.2026.12.08.09.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:47 -0800 (PST)
From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	linux-nfs@vger.kernel.org,
	Jeuk Kim <jeuk20.kim@samsung.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] NFSv4: Set the sequence slot ops where the slot is taken
Date: Tue,  8 Dec 2026 18:31:33 +0100
Message-ID: <20261208173257.3220930-2-snizovtsev@cloudlinux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173257.3220930-1-snizovtsev@cloudlinux.com>
References: <20261208173257.3220930-1-snizovtsev@cloudlinux.com>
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

The sequence slot operations of a request have to match the slot it
uses. Since commit 9c54afc10611 ("NFS: Move sequence slot operations
into minorversion operations"), nfs4_init_sequence() takes them from
the client it is given, but the slot is taken later, in
nfs4_setup_sequence(), from the client given there. For pNFS I/O these
are two clients: the read, write and commit setup functions pass the
MDS client, and the layout driver passes the data server client.

A flexfiles layout from an NFSv4.1+ MDS can name an NFSv4.0 data
server. The NFSv4.1 operations then run on an NFSv4.0 slot, whose table
has no session, and the first READ or WRITE completion oopses:

  KASAN: null-ptr-deref in range [0x00000000000003e8-0x00000000000003ef]
  Workqueue: rpciod rpc_async_schedule
  RIP: 0010:nfs41_sequence_process+0x110/0x11d0
  Call Trace:
   nfs4_read_done+0xf8/0x650
   nfs_readpage_done+0xe3/0x460
   nfs_pgio_result+0x86/0x1d0
   rpc_exit_task+0x155/0x680
   __rpc_execute+0x2ae/0xd90

The data server version comes from the GETDEVICEINFO reply, so the
server decides whether a client hits this.

Move the assignment to the top of nfs4_setup_sequence(), so that the
operations and the slot always come from the same client.

nfs4_open_confirm_done() called sr_slot_ops->done() directly. A task
that is cancelled before rpc_call_prepare runs still gets
rpc_call_done, now with sr_slot_ops not set. Call nfs4_sequence_done()
there, which checks for a slot first.

Fixes: 9c54afc10611 ("NFS: Move sequence slot operations into minorversion operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
---
The assignment has to be at the top of nfs4_setup_sequence(): the
function returns early for a slot that is already attached, and a task
that sleeps for a slot can get it from nfs41_assign_slot().

Testing is in the cover letter.

 fs/nfs/nfs4proc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b45..4f6641c1b1203 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -790,7 +790,6 @@ void nfs4_init_sequence(struct nfs_client *clp,
 	args->sa_privileged = privileged;
 
 	res->sr_slot = NULL;
-	res->sr_slot_ops = clp->cl_mvops->sequence_slot_ops;
 }
 
 static void nfs41_release_slot(struct nfs4_slot *slot)
@@ -1081,6 +1080,9 @@ int nfs4_setup_sequence(struct nfs_client *client,
 	struct nfs4_slot_table *tbl  = client->cl_slot_tbl;
 	struct nfs4_slot *slot;
 
+	/* The slot is taken from this client, also if the task sleeps for it */
+	res->sr_slot_ops = client->cl_mvops->sequence_slot_ops;
+
 	/* slot already allocated? */
 	if (res->sr_slot != NULL)
 		goto out_start;
@@ -2407,7 +2409,7 @@ static void nfs4_open_confirm_done(struct rpc_task *task, void *calldata)
 {
 	struct nfs4_opendata *data = calldata;
 
-	data->c_res.seq_res.sr_slot_ops->done(task, &data->c_res.seq_res);
+	nfs4_sequence_done(task, &data->c_res.seq_res);
 
 	data->rpc_status = task->tk_status;
 	if (data->rpc_status == 0) {
-- 
2.56.1


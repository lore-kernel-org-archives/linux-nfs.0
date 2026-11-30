Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055092;
	b=u3fvosXHvDP163RDEcThHuTjVX/iU3j9QzfG29NB00QRLk/CTvqNvLeiFPEuEPFKVd5D
	 +/1W2Qe7y4Lm7FRCLkwZhCKH3d1igL0k8ZUOf8wB18VYrrO6KBUMQkG5f7F+lBWy6gJ3A
	 8I31NZj7E8gHgj3FTp+XrmafY0vHtMFqpTisTCOwM2N1FIA66uxmgX6IMsaRiU3syfqnW
	 ptbwh0WFRg200tOlxihcxjsV2eSMqu/lfuvvxw46ebpi3fDe4Ug6Z1DPVT2dMalO+G2RX
	 msq7FEAi2eyVOm7k0aqmajRwHtzgemIqLvtATKv4U2m3Ne0fuzeQRtnqXmrBUwtThxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
	b=lCzMqR+fAnDX9LKhjH2+jnNGc6oZNRa6Og58elIyynDB2pesDa2v9XS+7PJcY2uKRH+L
	 kfWvdTt30cVZCV52A3BsuX5IVK+u9YzOo9YChszWh5pjKPzc0JjgY2xl58qozNdX3qT96
	 wsxHXmdongLn0NsQjByktr0pg7a0f7t+jd2H92jFSg6IKAW7T1081zY5/q3nE4JvWtO2R
	 ljW56Icad/GVo4wICFNwc0xE1Mk6h6G026/l1M+80brGJk28Qa8sa8LpEWFT6qC8oUpj6
	 f6gBSy+6ZoCNR1a92QmFTEi0stfKdbAsdpmjFk1uvmaIXqV9ir2eOui8LfXBhjRx/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WdJFr5SQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ED2606A330
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7ED2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=WdJFr5SQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so7150297f8f.3
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055090; x=1796659890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=WdJFr5SQAz+YECD2ns8Lq7pR+hZTxhZRSxOcphvK2cILcsBAgbNY/A0uPC7yEc9NI3
         AahUcqM757VGVvvCmuePf48rLZ3R38wriwZaUf+DAb0of8vGdfy9pxRMilnqcT3sNI54
         n4LDPM7KXl1j5+WE5vq13VMO7vSwaD6pYgLkjmnZeHZJK8VN8/6oE4/ttfMqAAYJ7zo/
         tZtPsn3ouNde0by1HQHIgmj93oHwW4degR9JolQmWQREm3JS7xGwTb1FF2Z7m+b3gMly
         9ATVpAUJsR+eHEH+Gm2xFRt6TVWYs8GaJWFvzKvz0ci8NG5mY59G8W2KQHCvas4Sn6/2
         Lrng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055090; x=1796659890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cuo7ik8Dm3INmc5Eey3HB3JXslqAEmSmVqTHzfP3e0c=;
        b=OX4LZDmDs0H7FDlohEQFnVDfxO678J6KgUruqOtseu5kF+8T3yjC4Kh98hNq2XT2Mi
         M1Ubl5cEHwmP0ZIUsxh7JHC7G4dhTLlAQsCsvXmJFYSfR2AFLMnejQwA/aB1Ew3Bdkh/
         1PshsQ2hHPoyAq5iTQocFqFdagzExzdCc54QNvP5T3YvjSZtWIqQWZiI8Scq32AbwJ83
         KemzVPDcr4b2DcIVHDNgBJ4Kdm7yggNCCSMA4WWcT1I59hMKCzBcw+Z8W8eJWWd3GbIJ
         S+aXMluq+eJ4aVLTdbpcd81p71bzyd50l62KkGbcFXK0ItvGNJHsxRTwlvIiFSqYjL9z
         854w==
X-Gm-Message-State: APuU4Z/xEA2/PFudlby+iWUdDdZCWn/HCCZGMxhIsbOvYuxRhLZS5T0N
	94pVuCtwdU+pWASeL7ESDMIgN75xAbq5AUOuFYcnprETZDgudIzL6SnACDI74vA9J61SwD7bsXv
	2z6YM
X-Gm-Gg: AZFdTZcEq0TQptl2qqMX72TxoLwU4Nenk0dk67vi5iWC3wRcShYCgzVxdcx8yEjFXNW
	mhwyJEK7PYfqD7TAgGrT5JqpHlvuXN32a9ggs6ZgUL+UjZMvBmTErcVWRerspEWDChADdzVaeb/
	UI4uK+D4PJWxa+pwT4n6EUWtTlvrPPrZGJclZJtvNQUmnKce3cI1kvJ4E9vROnkYrZc93JRxVWS
	d2/RS64FyWXIVGXQtPdrjEN+LOq1Z1JD7+rYQYvs+CuN4097dxz6mpvIac35ILxeJ4RIzdMWeBH
	u8fsExNrquPnIZTvqZ8lj7W5pFazeg4THN7jP0QanWwb7dRFw8lAq5SU4Mr+v8QIGujQL8ziz2W
	wZ8zfDax+y1qGwL5lvvMOLB7+xUfZ1UJlwDr6bmV+irw+p90xGeTATrCzyb8gq9M98rAqirAChw
	OYsLi+DB0BXMEkJR7yAvr+EmlspfdjBGLclvlBaiuJVSRTdRN/u710qXc6MSCXwJ6wrWOGc2GbO
	13ipFefm4MmGDtohM3vB+Ox2thk49Op9P3h/S8ICmgHcCSR/I3KyqdA8xeUFshSMVMd/DhSOWog
	Yoy58cHSBXs26lD/8zjoVa9y1mKKqmabTELDF7YZBZWLqJoAGJKo4LFUeNQ=
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr62539826f8f.45.1796055090257;
        Mon, 30 Nov 2026 08:11:30 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:29 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 5/5] nfs: set FOP_DIO_PARALLEL_WRITE
Date: Mon, 30 Nov 2026 18:09:46 +0200
Message-ID: <20261130161103.1972677-6-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161103.1972677-1-avi@lists.scylladb.com>
References: <20261130161103.1972677-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

NFS direct writes take inode->i_rwsem shared, via nfs_start_io_direct(),
so they already run in parallel against a single inode.  Without
FOP_DIO_PARALLEL_WRITE io_uring hashes any O_DIRECT write it has to punt
onto a per-inode work queue, needlessly serialising them.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/file.c     | 2 +-
 fs/nfs/nfs4file.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 8e119b55577d9..0259c3a07f72b 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -1015,8 +1015,8 @@ const struct file_operations nfs_file_operations = {
 	.lock		= nfs_lock,
 	.flock		= nfs_flock,
 	.splice_read	= nfs_file_splice_read,
 	.splice_write	= iter_file_splice_write,
 	.check_flags	= nfs_check_flags,
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
 EXPORT_SYMBOL_GPL(nfs_file_operations);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 1cbb4160377c3..bdb8012f3d2e9 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -459,7 +459,7 @@ const struct file_operations nfs4_file_operations = {
 	.fallocate	= nfs42_fallocate,
 	.remap_file_range = nfs42_remap_file_range,
 #else
 	.llseek		= nfs_file_llseek,
 #endif
-	.fop_flags	= FOP_DONTCACHE,
+	.fop_flags	= FOP_DONTCACHE | FOP_DIO_PARALLEL_WRITE,
 };
-- 
2.56.1


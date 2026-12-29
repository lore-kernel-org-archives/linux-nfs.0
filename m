Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503423;
	b=4Mu6HdggpgV4iQU7I1UisKSDqoopOybMLcY+Klr0b3IbLH9t+0DSf5czXt+nrCoMvVlv
	 wR+7dj5W8zIrSBr68sxwB7diAKUdS/HhQRSU1nUaeFFFLbZKhlXU+4e0+d/UPa7HYsarV
	 TP3SpC0xrlfLR9zxs5hS6IQm6rJ3tW6M2O2p6DQ4TmtxEcARNBYAINDx/3uqo0+ID2USq
	 X/0pcjlWJ6auw6Vd+fpnyDv07y+KfFwCJ6TEcon1RmavTlmzVDXilZSzd+O7oqPMWhIvX
	 e9B+1n4tKovak239kvUKdzNie31OXtxZUXfpy592cATN9v24vO1dY6GY3M+ii+owVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
	b=mv+pRtK2aMZotcrLe3HnbA7zI/JYDfAVm+OFj7U2imKV5/5eaQHsf5Hv4KBj/SgUN1yH
	 7RextqM0RDKulwNqReqw/QEymuOfVWVHpceJFoH9Izdn3obpuq0jdSFSEg2Cv6Dd9L5uS
	 DKUdexZybekws1kfdfo3B+7BXyxN2Lgj7UCMu318q8Aegr/7R+qjGTXo7JVxgY+EVJK0v
	 IH1LQKXMNHxaGB3HIM8rlfal78PWbf2Ako7fIh1qpTKYLZaobpW6om7QbEHPlMKDQ9xwP
	 zEEYOrx2X/SlLfhTNM5lrmiU0iK13oV4Nrup3NurLR8tqZUhOF375Q8Gc3C71GFpMGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09853606A682
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 00:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09853606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso8982815e9.3
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503421; x=1799108221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=NHdqTwe37pV9GdsEz8E0NC9r0CoYOadWohBeCMWvKNHb2dcprsNjbV8w8XmyaoTy4a
         X6SgJ4W2U3kIXGHPMG5PcvakWMT2h7WoFBTSGkit3pvblviFQIi0J+h8NEZ/wYYH5TDH
         PU9vHQkGghUq52fbXvIp75XQeeoF67U/AR8tLnW4f1+x7bCLV0fBY7RjxreYB3xfa05B
         XzFlgI6f1PaXt8tZ6nxE9qtxzImUwLH66HGW9cUBXDJCACMsQK7rEmodlJ39UDqcpP8Z
         SbCX8d5hwIM0b5oUUs3zawfm+SGBWoapTN/QaN2KdrSB1jcMGn6lMdShgRPp9Qnz9Onb
         Esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503421; x=1799108221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=h7QZ4XRLDcelctiEvQB5Nvw6epfpzKSLmHS00NboY1faJu7J0wYDuRWCsjhF5ZMp3b
         5Iv/O9O7nlDvFlnCXCec1S39T5kgyjgyo/eKFJdWowfmCQWPPMFudfc5z584obCrLZfF
         eJmxf12/kEsi629Le3WNLsr2esfdUstNcn8OAt/WbmrFd1SDoVF7+KMdTcDTBjdE+jaj
         VuDJQ8UmB0oI2MKhqIEQ2YevzFICQn3msQSY+dg1z4+dyBgysptP/1i1h9HJperq/+Lj
         MlV/3sOAIXfvHmm5GUZO48wjqQdNCpYRIFrej83OtiMjeieKP3tFKuEFbajkH9brjMSw
         nuQg==
X-Forwarded-Encrypted: i=1; AL+hErH6n4GOOx1kI5zHPpNajOAbMMjKjs5YPulBln2ZPk5FVEgzSHKPk20sKrARKQHoLObrl1Z5LqD8Shc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmL5Bo/kpooEi4mlx/kBdDl1ginbSQvqyPRYDUov99un5/MvUY
	Z5NDvxBCI3fHD/LWa5LxoJap55dtCdk+2k3GowEMQ6R2IYCRMRMvRmth
X-Gm-Gg: AZFdTZdS5id2rfVcyyJCq4LasBcUu3zYSjsz89Tof/qPncFKxCA+da7KU7H1FZXQaZd
	88Y02lQCNMZ7sdFqelqjvhHtvTNg+cV92zVz6QfhfqHNsaYlfeQbncWl91Xrt8mR61tDPFHrS01
	V4UeIltghrADr9z9geObsNrkYniuLoEaF1N1shO4u64NHUxrjMhVa4IEdhb3+AoGGPA48gi6040
	BDMQiXctu/2tU/2TIgu4+Jkl0cNh/IU+3Kgjuy2zlxT1eVPAiQFTRypaSEtlP5R1/Dxzk3nW8I3
	Dc66H15uzrSYK0NacJUyPrf6gB0KKtpb9XLp17Xg931oE+5+/volq47Fpt4q6qZEDJt1gjQJzGf
	JOst2F7TVJIgzuxKutZj/3c5rXZsezda2UqGTmr76hxJBXOuUQZIKj72B6gjB5ZJFpolIeCpzxJ
	Kav2I+I4hDZ9WSlAGPADBrztKd5MdCIdvhdtUP8MEQqtY4WDogz7szjL5ccyx41DHnbwxsj/5U/
	WPPcBBjAgo6cx1ZHdVlWj+wjt2l1R1kSaDZ4CwBSdDXkNjK0m7NqnVRnB0QeIwuda6gLBZtrQWV
	Pyf7LWZzdmjuuK9KLoFQR/Msw0fVYbm3ODGdCR25bXrzkXU7KpWX+tdXtIJkl6v0HBG3YWcGiyp
	68VWcZw/a5zLscn+LC3+7ZCUoM9csFeJHF7GuiTuLP0ubOQ==
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr251998215e9.25.1798503421232;
        Mon, 28 Dec 2026 16:17:01 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:59 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>,
	Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>,
	Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>,
	keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>,
	BINAND Nicolas <nibi8z@proton.me>
Subject: [PATCH v2 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:16:38 +0100
Message-ID: <20261229001646.338502-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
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

id_resolver keys carry ID mapping results for the NFS client, which
requests them while using the private id_resolver_cache credentials.
Nothing stops userspace from creating keys of this type itself, and
request_key(2) then has /sbin/request-key run the idmap handler for a
string chosen by the caller, for the same reason described in the
preceding dns_resolver commit: no ->vet_description() hook rejects
callers other than the NFS client itself.

Add one, following the same pattern.  Unlike dns_resolver, no network
reachability from an isolated namespace has been demonstrated through
this specific path; this is included as defense in depth against the
same unauthenticated-upcall shape, not as an independently confirmed
namespace escape.

The id_legacy type is left alone: it has its own ->request_key() and
never runs /sbin/request-key.

This is visible to userspace: request_key(2) and add_key(2) can no longer
create id_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 fs/nfs/nfs4idmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..807482be140f 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
+static int id_resolver_vet_description(const char *description)
+{
+	if (current_cred() != id_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 static struct key_type key_type_id_resolver = {
 	.name		= "id_resolver",
+	.vet_description = id_resolver_vet_description,
 	.preparse	= user_preparse,
 	.free_preparse	= user_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2

